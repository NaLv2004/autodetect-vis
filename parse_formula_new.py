import re
import numpy as np

class SystolicCodeGenerator:
    def __init__(self, max_add_ops=4):
        self.code = []
        self.T = []
        self.variables = set()
        self.constants_map = {} # Value -> Name
        self.constants_list = []
        self.max_add_ops = max_add_ops
        
        # STT Definitions (Stored as np.array objects)
        # Type 2: b = Hx (Rx rows mapped to X axis)
        self.STT_MAT_H = np.array([[0, 1, 0], [1, 0, 0], [0, 0, 1]]) 
        # Type 1: d = HTb (Tx rows mapped to X axis)
        self.STT_MAT_HT = np.array([[0, 1, 0], [0, 0, 1], [1, 0, 0]]) 
        # Vector ops
        self.STT_VEC = np.array([[0], [0], [1]]) 
        
        # State
        self.var_counters = {'b': 0, 'd': 0, 'v': 0, 'v_sig': 0}
        self.matrix_counters = {'H': 1, 'HT': 1}
        self.cache = {} 
        self.x_idx = 0
        
        # Pre-register standard vars
        self.variables.add("Tx")
        self.variables.add("Rx")
        self.variables.add("sigma2")
        self.variables.add("D_inv")
        self.variables.add("y")
        self.variables.add("zeros") 

    def _get_const_name(self, val_str):
        """Register a constant value and return its symbolic name."""
        try:
            val = float(val_str)
        except ValueError:
            return val_str # It's already a symbol

        if val in self.constants_map:
            return self.constants_map[val]
        
        c_name = f"C{len(self.constants_map) + 1}"
        self.constants_map[val] = c_name
        self.constants_list.append(c_name)
        self.variables.add(c_name)
        return c_name

    def _get_new_var(self, prefix):
        self.var_counters[prefix] = self.var_counters.get(prefix, 0) + 1
        name = f"{prefix}{self.var_counters[prefix]}"
        self.variables.add(name)
        return name

    def _add_code(self, code_str, stt_obj):
        self.code.append(code_str.strip())
        self.T.append(stt_obj)

    def parse_term(self, term_str):
        """
        Parses a term string into a structured dictionary.
        Handles A -> H^T*H + sigma^2*I decomposition.
        """
        term_str = term_str.strip()
        if not term_str: return []
        
        parts = term_str.split('·')
        
        # 1. Handle Coefficient
        coeff_raw = parts[0].replace(' ', '')
        if coeff_raw.startswith('+'): coeff_raw = coeff_raw[1:]
        
        # Extract sign and value
        sign_multiplier = ""
        val_str = coeff_raw
        if coeff_raw.startswith('-'):
            sign_multiplier = "-"
            val_str = coeff_raw[1:]
        
        const_name = self._get_const_name(val_str)
        
        ops = [op.strip() for op in parts[1:-1]]
        
        terms_to_process = [{'coeff_sign': sign_multiplier, 'coeff_name': const_name, 'ops': ops, 'sigma_scaled': False}]
        final_terms = []
        
        # Expand 'A' operators
        while terms_to_process:
            current = terms_to_process.pop(0)
            if 'A' in current['ops']:
                idx = current['ops'].index('A')
                pre = current['ops'][:idx]
                post = current['ops'][idx+1:]
                
                # Path 1: A -> H^T * H
                ops_1 = pre + ['H_T', 'H'] + post
                terms_to_process.append({
                    'coeff_sign': current['coeff_sign'],
                    'coeff_name': current['coeff_name'],
                    'ops': ops_1,
                    'sigma_scaled': current['sigma_scaled']
                })
                
                # Path 2: A -> sigma^2 * I
                ops_2 = pre + post
                terms_to_process.append({
                    'coeff_sign': current['coeff_sign'],
                    'coeff_name': current['coeff_name'],
                    'ops': ops_2,
                    'sigma_scaled': True 
                })
            else:
                # Cleanup 'I'
                current['ops'] = [op for op in current['ops'] if op != 'I']
                final_terms.append(current)
                
        return final_terms

    def generate_chain(self, ops, source_var):
        """Generates code for vector/matrix chains with 1D indexing and Triple Loops."""
        curr = source_var
        processed_ops_sig = ""
        
        for op in reversed(ops):
            chain_key = f"{source_var}|{processed_ops_sig}|{op}"
            
            if chain_key in self.cache:
                curr = self.cache[chain_key]
            else:
                if op == 'H':
                    # b = H * x (Matrix-Vector)
                    res = self._get_new_var('b')
                    h_name = f"H{self.matrix_counters['H']}"
                    self.variables.add(h_name)
                    
                    code = f"""
for i in range({{Rx}}):
    for j in range(1):
        for k in range({{Tx}}):
            {res}[i] += {h_name}[i,k] * {curr}[k]
"""
                    self._add_code(code, self.STT_MAT_H)
                    curr = res
                    
                elif op == 'H_T':
                    # d = HT * b (Matrix-Vector)
                    res = self._get_new_var('d')
                    ht_name = f"HT{self.matrix_counters['HT']}"
                    self.variables.add(ht_name)
                    
                    code = f"""
for i in range({{Tx}}):
    for j in range(1):
        for k in range({{Rx}}):
            {res}[i] += {ht_name}[i,k] * {curr}[k]
"""
                    self._add_code(code, self.STT_MAT_HT)
                    curr = res
                    
                elif op == 'D_inv':
                    # v = D_inv * v (Element-wise)
                    res = self._get_new_var('v')
                    code = f"""
for i in range({{Tx}}):
    {res}[i] = D_inv[i] * {curr}[i]
"""
                    self._add_code(code, self.STT_VEC)
                    curr = res
            
            processed_ops_sig = f"{processed_ops_sig}|{op}" if processed_ops_sig else op
            self.cache[chain_key] = curr
            
        return curr

    def generate_summation(self, target_var, base_var, terms_list):
        """
        Generates summation code respecting max_add_ops using 1D indexing.
        Ensures no chained multiplications in the summation line.
        """
        algebraic_terms = []
        for t in terms_list:
            prefix = t['sign'] if t['sign'] == '-' else '' 
            scalar = t['scalar']
            vec = t['vec']
            # Here scalar is guaranteed to be a single coefficient (e.g., C1)
            # vec is guaranteed to be a pre-calculated vector (possibly scaled by sigma2)
            algebraic_terms.append(f"{prefix}{scalar}*{vec}[i]")

        batch_size = self.max_add_ops - 1
        current_batch = algebraic_terms[:batch_size]
        remaining_terms = algebraic_terms[batch_size:]
        
        rhs_expr = f"{base_var}[i]"
        for term in current_batch:
            if term.startswith('-'):
                rhs_expr += f" {term}"
            else:
                rhs_expr += f" + {term}"
                
        self._add_code(f"""
for i in range({{Tx}}):
    {target_var}[i] = {rhs_expr}
""", self.STT_VEC)

        while remaining_terms:
            batch = remaining_terms[:batch_size]
            remaining_terms = remaining_terms[batch_size:]
            
            rhs_expr = f"{target_var}[i]"
            for term in batch:
                if term.startswith('-'):
                    rhs_expr += f" {term}"
                else:
                    rhs_expr += f" + {term}"
            
            self._add_code(f"""
for i in range({{Tx}}):
    {target_var}[i] = {rhs_expr}
""", self.STT_VEC)

    def process(self, input_text):
        blocks = input_text.strip().split('[Iteration')
        
        for block in blocks:
            if not block.strip(): continue
            lines = block.strip().split('\n')
            iter_idx = int(lines[0].split(']')[0].strip()) - 1
            
            # --- Step 1: Base Vectors (x, m, r) ---
            x_curr = f"x{self.x_idx}"
            self.variables.add(x_curr)
            
            if iter_idx == 0:
                self._add_code(f"x0 = np.zeros(Tx)", self.STT_VEC)
                m_curr = "zeros"
                r_curr = "y" 
            else:
                # m = x_k - x_k-1
                m_curr = f"m{iter_idx}"
                self.variables.add(m_curr)
                x_prev = f"x{self.x_idx-1}"
                self._add_code(f"""
for i in range({{Tx}}):
    {m_curr}[i] = {x_curr}[i] - {x_prev}[i]
""", self.STT_VEC)
                
                # Hx calculation (Triple Loop)
                hx = self._get_new_var('b')
                h_name = f"H{self.matrix_counters['H']}"
                self.variables.add(h_name)
                self._add_code(f"""
for i in range({{Rx}}):
    for j in range(1):
        for k in range({{Tx}}):
            {hx}[i] += {h_name}[i,k] * {x_curr}[k]
""", self.STT_MAT_H)
                
                # r calculation
                r_curr = f"r{iter_idx}"
                self.variables.add(r_curr)
                self._add_code(f"""
for i in range({{Rx}}):
    {r_curr}[i] = y[i] - {hx}[i]
""", self.STT_VEC)

            # --- Step 2: Parse Phi/Psi Updates ---
            update_terms = []
            
            for line_key in ["Δx_phi", "Δx_psi"]:
                line = next((l for l in lines if line_key in l), "")
                if line and "=" in line:
                    content = line.split("=", 1)[1].strip()
                    if "0" not in content or len(content) > 5:
                        source = r_curr if "phi" in line_key else m_curr
                        if source != "zeros":
                            raw_terms = re.split(r'(?=[+-])', content)
                            for rt in raw_terms:
                                parsed = self.parse_term(rt)
                                for p in parsed: p['source_var'] = source
                                update_terms.extend(parsed)

            # --- Step 3: Generate Chain & Summation ---
            summation_components = []
            for t in update_terms:
                res_vec = self.generate_chain(t['ops'], t['source_var'])
                
                # [MODIFIED] Handle Sigma Scaling independently to avoid C*sigma*v
                final_vec = res_vec
                if t['sigma_scaled']:
                    # Create intermediate vector: v_sig = sigma2 * v
                    sigma_vec = self._get_new_var('v_sig')
                    self._add_code(f"""
for i in range({{Tx}}):
    {sigma_vec}[i] = sigma2 * {res_vec}[i]
""", self.STT_VEC)
                    final_vec = sigma_vec
                
                # Now scalar is just the coefficient constant
                scalar_str = t['coeff_name']
                
                summation_components.append({
                    'scalar': scalar_str,
                    'vec': final_vec,
                    'sign': t['coeff_sign']
                })

            self.x_idx += 1
            x_next = f"x{self.x_idx}"
            self.variables.add(x_next)
            
            if not summation_components:
                self._add_code(f"for i in range({{Tx}}): {x_next}[i] = {x_curr}[i]", self.STT_VEC)
            else:
                self.generate_summation(x_next, x_curr, summation_components)
            
            # --- Step 4: Advance ---
            self.matrix_counters['H'] += 1
            self.matrix_counters['HT'] += 1
            self.cache = {} 

        return self.code, self.T, list(self.variables)

# ==========================================
# Main Execution
# ==========================================

# input_text = """

# [Iteration 1]
#   Update Step:
#     Δx_phi = - 24.734·A·H_T·r + 12.888·H_T·r - 1.522·H_T·r - 0.012·D_inv·H_T·r
#     Δx_psi = 0 (No Momentum at k=0)

# [Iteration 2]
#   Update Step:
#     Δx_phi = - 29.080·A·H_T·r + 16.175·H_T·r - 1.175·H_T·r - 0.060·D_inv·H_T·r
#     Δx_psi = - 0.139·A·m + 0.079·I·m - 0.053·D_inv·A·m + 0.030·D_inv·m - 0.003·D_inv·m - 0.001·D_inv·D_inv·m
# """

# # 限制每次加法最多4个操作数
# gen = SystolicCodeGenerator(max_add_ops=4)
# code_list, stt_list, var_list = gen.process(input_text)

# # --- 验证输出 ---
# print("=== Variables ===")
# print(sorted(var_list))

# print("\n=== Generated Code (Checking No Chained Multiplications) ===")
# # 检查 Iteration 2 涉及 sigma2 的部分
# # 理论上应该看到 v_sig 变量的生成，以及最终求和中只有 C * vec
# for c in code_list:
#     if "v_sig" in c or "x2[i] =" in c:
#         print(c)