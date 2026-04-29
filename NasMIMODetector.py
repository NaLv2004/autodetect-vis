import torch
import torch.nn as nn
import torch.nn.functional as F
import torch.optim as optim
from torch.utils.data import TensorDataset, DataLoader
import math
import numpy as np
import os
import matplotlib.pyplot as plt
import numpy as np
import torch
import torch.nn.functional as F
import torch.nn as nn
import os
import random
import re

# ==========================================
# 0. 辅助: 尝试导入基线求解器
# ==========================================
try:
    from baseline_solvers import mmse_solver, batch_mmse_solver_optimized, batch_cg_solver
except ImportError:
    # print("Warning: baseline_solvers module not found. Using dummy baselines.")
    def batch_cg_solver(A, b, x_init=None, max_iters=10, tol=1e-6): 
        return torch.zeros(A.shape[0], A.shape[2], 1, device=A.device), None
    def batch_mmse_solver_optimized(A, b): 
        return torch.zeros(A.shape[0], A.shape[2], 1, device=A.device)

# ==========================================
# 1. 配置类 (Configuration)
# ==========================================
import torch

class MIMOConfig:
    def __init__(self, config=None):
        if config is None:
            config = {}
            
        # 默认设备检测
        default_device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
        self.DEVICE = config.get('DEVICE', default_device)
        
        # MIMO 系统参数
        self.Nt = config.get('Nt', 32)              # 发射天线
        self.Nr = config.get('Nr', 64)              # 接收天线
        self.ModType = config.get('ModType', 16)    # 16-QAM
        
        # 信噪比参数
        self.EbN0 = config.get('EbN0', 16.0)
        self.EbN0_min = config.get('EbN0_min', 5.0)
        self.EbN0_max = config.get('EbN0_max', 16.0)
        self.EbN0_step = config.get('EbN0_step', 1.0)
        
        # 求解器维度 (实数域)
        # 逻辑：如果 config 里指定了 N_SOLVER 则用指定的，否则根据当前的 Nt 计算
        self.N_SOLVER = config.get('N_SOLVER', 2 * self.Nt)
        
        # 训练参数
        self.BATCH_SIZE = config.get('BATCH_SIZE', 2000)
        self.N_ITER = config.get('N_ITER', 4)       # 迭代次数
        self.N_STAGES = config.get('N_STAGES', 2)   # 每个迭代步内部的深度 (Layer Depth)
        self.EPOCHS = config.get('EPOCHS', 50000)
        self.SPARSITY_LAMBDA = config.get('SPARSITY_LAMBDA', 5E-4)
        self.LR = config.get('LR', 0.005)
        
        # 评估参数
        self.val_full_snr_step = config.get('val_full_snr_step', 50)
        self.TRAIN_ON_MULTI_SNR = config.get('TRAIN_ON_MULTI_SNR', False)
        self.USE_THRESHOLD_EVAL = config.get('USE_THRESHOLD_EVAL', True)
        self.THRESHOLD_EVAL = config.get('THRESHOLD_EVAL', 5E-3)
        self.LIMITED_SPARSITY = config.get('LIMITED_SPARSITY', True)
        self.LIMITED_SPARSITY_LIST = config.get('LIMITED_SPARSITY_LIST', [1])
        self.DETECTOR_OUTPUT_PATH = config.get('EQUATION_OUTPUT_PATH', "detector_output.txt")
        # 路径与日志
        self.log_dir = "log"
        if not os.path.exists(self.log_dir):
            os.makedirs(self.log_dir)
            
        self.LOG_PATH = os.path.join(self.log_dir, "log1210.txt")
        self.CHECKPOINT_DIR = "checkpoint"
        self.SAVE_STEP = 100
        self.CHECKPOINT_DIR_SUB = f"{self.CHECKPOINT_DIR}\\BER_Nt{self.Nt}_Nr{self.Nr}_Q{self.ModType}_T{self.N_ITER}_S_{self.N_STAGES}_s{self.EbN0_min:.1f}_e{self.EbN0_max:.1f}"
    
    @property
    def EbN0_range_full(self):
        length = int((self.EbN0_max - self.EbN0_min) / self.EbN0_step) + 1
        return np.linspace(self.EbN0_min, self.EbN0_max, length)

    @property
    def ber_save_file_path(self):
        return os.path.join(self.log_dir, 
                            f"BER_Nt{self.Nt}_Nr{self.Nr}_Q{self.ModType}_StateSpace.txt")

# ==========================================
# 2. MIMO 调制解调工具类 (Modem)
# ==========================================
class MIMOModem:
    def __init__(self, mod_type, device):
        self.mod_type = mod_type
        self.device = device
        self.points, self.norm_factor = self._get_qam_constellation()
        self.gray_map, self.m_pam = self._get_pam_gray_map()
        self.bits_per_pam = int(math.log2(self.m_pam))

    def _get_qam_constellation(self):
        if self.mod_type == 4: points = [-1, 1]; norm_factor = math.sqrt(2)
        elif self.mod_type == 16: points = [-3, -1, 1, 3]; norm_factor = math.sqrt(10)
        elif self.mod_type == 64: points = [-7, -5, -3, -1, 1, 3, 5, 7]; norm_factor = math.sqrt(42)
        else: raise ValueError("Unsupported ModType")
        return torch.tensor(points, device=self.device), norm_factor

    def _get_pam_gray_map(self):
        m_pam = int(math.sqrt(self.mod_type))
        def generate_gray_sequence(n):
            if n == 1: return [0, 1]
            prev = generate_gray_sequence(n - 1)
            return prev + [x + (1 << (n - 1)) for x in reversed(prev)]
        bits_per_pam = int(math.log2(m_pam))
        gray_map = torch.tensor(generate_gray_sequence(bits_per_pam), device=self.device, dtype=torch.long)
        return gray_map, m_pam

    def calculate_ber(self, x_est, x_gt):
        x_scaled = x_est * self.norm_factor
        x_indices = torch.round((x_scaled + (self.m_pam - 1)) / 2.0).long()
        x_indices = torch.clamp(x_indices, 0, self.m_pam - 1)
        est_gray_int = self.gray_map[x_indices.view(-1)].view(x_indices.shape)
        
        x_gt_scaled = x_gt * self.norm_factor
        x_gt_indices = torch.round((x_gt_scaled + (self.m_pam - 1)) / 2.0).long()
        x_gt_indices = torch.clamp(x_gt_indices, 0, self.m_pam - 1)
        gt_gray_int = self.gray_map[x_gt_indices.view(-1)].view(x_gt_indices.shape)
        
        xor_diff = est_gray_int ^ gt_gray_int
        total_bit_errors = 0
        for i in range(self.bits_per_pam):
            total_bit_errors += ((xor_diff & (1 << i)) >> i).sum().item()
        total_bits = x_est.numel() * self.bits_per_pam
        return total_bit_errors, total_bits

# ==========================================
# 3. 数据生成器 (Data Generator)
# ==========================================
class DataGenerator:
    def __init__(self, config, modem):
        self.cfg = config
        self.modem = modem

    def create_dataset(self, num_samples, eb_n0_db):
        Nt, Nr = self.cfg.Nt, self.cfg.Nr
        device = self.cfg.DEVICE
        
        # 1. 符号与信道
         # 1. 生成 QAM 符号 x (复数形式)

        # points, norm_factor = self.modem.get_qam_constellation(self.cfg.ModType, device)
        # 随机选择索引
        points = self.modem.points
        norm_factor = self.modem.norm_factor
        idx_real = torch.randint(0, len(points), (num_samples, Nt), device=device)
        idx_imag = torch.randint(0, len(points), (num_samples, Nt), device=device)
        
        x_real_part = points[idx_real] / norm_factor
        x_imag_part = points[idx_imag] / norm_factor
        
        # 构造实数域 x_gt [B, 2*Nt, 1]
        x_gt = torch.cat([x_real_part, x_imag_part], dim=1).unsqueeze(2)
        
        # 2. 生成信道 H (瑞利衰落, CN(0,1))
        # H_complex = H_r + jH_i
        H_real_part = torch.randn(num_samples, Nr, Nt, device=device) * math.sqrt(0.5)
        H_imag_part = torch.randn(num_samples, Nr, Nt, device=device) * math.sqrt(0.5)
        
        # 3. 计算噪声功率
        # SNR = Eb/N0 * log2(M) * (Nr/Nt) ? 
        # 通常定义: SNR_dB = EbN0_dB + 10*log10(bits_per_symbol)
        # Noise Variance sigma^2 = 1 / 10^(SNR/10) (假设信号功率归一化为1)
        bits_per_symbol = math.log2(self.cfg.ModType)
        # snr_dB = EbN0_dB + 10 * math.log10(bits_per_symbol)
        # sigma2 = 1.0 / (10 ** (snr_dB / 10.0))
        tmp = 10 ** (eb_n0_db / 10.0) * bits_per_symbol * 1.0 * Nt
        sigma2 = (Nt * Nr) / tmp
        noise_std = math.sqrt(sigma2 / 2) # 实部虚部各分一半功率
        
        # 4. 生成噪声 n
        n_real_part = torch.randn(num_samples, Nr, 1, device=device) * noise_std
        n_imag_part = torch.randn(num_samples, Nr, 1, device=device) * noise_std
        
        # 5. 系统方程 y = Hx + n (复数运算模拟)
        # (Hr + jHi)(xr + jxi) = (Hrxr - Hixi) + j(Hrxi + Hixr)
        y_real_part = torch.bmm(H_real_part, x_real_part.unsqueeze(2)) - torch.bmm(H_imag_part, x_imag_part.unsqueeze(2)) + n_real_part
        y_imag_part = torch.bmm(H_real_part, x_imag_part.unsqueeze(2)) + torch.bmm(H_imag_part, x_real_part.unsqueeze(2)) + n_imag_part
        
        # 6. 转换为实数域矩阵形式
        # H_real = [Hr, -Hi]
        #          [Hi,  Hr]
        top = torch.cat([H_real_part, -H_imag_part], dim=2)
        bot = torch.cat([H_imag_part,  H_real_part], dim=2)
        H_real = torch.cat([top, bot], dim=1) # [B, 2Nr, 2Nt]
        
        y_real = torch.cat([y_real_part, y_imag_part], dim=1) # [B, 2Nr, 1]
        
        # 7. 构建 MMSE 线性方程组 Ax = b
        # A = H^T H + sigma^2 I
        # b = H^T y
        H_T = H_real.transpose(1, 2)
        A = torch.bmm(H_T, H_real)
        
        # 添加正则化项 sigma^2 * I
        eye = torch.eye(2*Nt, device=device).unsqueeze(0)
        A = A + sigma2 * eye
        
        b = torch.bmm(H_T, y_real)
        
        # 8. 归一化 (对神经网络训练很重要，保持 A 和 b 相同缩放以维持 x 不变)
        # 使用 A 的最大行和进行缩放
        scaling_factor = torch.max(torch.sum(torch.abs(A), dim=2), dim=1, keepdim=True).values.unsqueeze(2)
        A_norm = A / scaling_factor
        b_norm = b / scaling_factor
            
        return TensorDataset(H_real, y_real, A_norm, x_gt, scaling_factor.squeeze(2))

    def create_mixed_dataset(self, num_samples, ebn0_array):
        # 简化的混合数据生成
        chunk = num_samples // len(ebn0_array)
        dsets = [self.create_dataset(chunk, snr) for snr in ebn0_array]
        tensors = [torch.cat([d.tensors[i] for d in dsets]) for i in range(5)]
        return TensorDataset(*tensors)

# ==========================================
# 4. 双流状态机求解器 (Two-Stream State Machine Solver)
# ==========================================
class OperatorPool:
    """
    定义所有基础算子，并打上维度标签
    Dimension ID: 0 -> N (Signal Space), 1 -> M (Measurement Space)
    """
    def __init__(self):
        # 算子名称列表
        self.op_names = ["I_N", "A", "D_inv", "H", "H_T", "I_M"]
        self.n_ops = len(self.op_names)
        
        # 维度转移掩码 [Dim_In, Dim_Out, Op_Idx]
        # Dim 0: N, Dim 1: M
        self.mask = torch.zeros(2, 2, self.n_ops)
        
        # 0: I_N (N -> N)
        self.mask[0, 0, 0] = 1
        # 1: A (N -> N)
        self.mask[0, 0, 1] = 1
        # 2: D_inv (N -> N)
        self.mask[0, 0, 2] = 1
        # 3: H (N -> M)
        self.mask[0, 1, 3] = 1
        # 4: H_T (M -> N)
        self.mask[1, 0, 4] = 1
        # 5: I_M (M -> M)
        self.mask[1, 1, 5] = 1

    def get_operators(self, H, A, s_factor):
        """
        实例化所有算子
        H: [B, M, N]
        A: [B, N, N] (Normalized)
        s_factor: [B, 1, 1]
        """
        B, M, N = H.shape
        device = H.device
        
        # 为了数值稳定性，H 和 H_T 需要根据 s_factor 进行归一化
        # A ~ H^T H / s -> H_norm ~ H / sqrt(s)
        # 这里我们做简单的幅度匹配
        sqrt_s = torch.sqrt(s_factor + 1e-8)
        H_norm = H / sqrt_s
        H_T_norm = H.transpose(1, 2) / sqrt_s
        
        I_N = torch.eye(N, device=device).unsqueeze(0).expand(B, -1, -1)
        I_M = torch.eye(M, device=device).unsqueeze(0).expand(B, -1, -1)
        
        diag_A = torch.diagonal(A, dim1=-2, dim2=-1)
        D_inv = torch.diag_embed(1.0 / (diag_A + 1e-6))
        
        # 列表顺序必须与 __init__ 中的 mask 对应
        # [I_N, A, D_inv, H, H_T, I_M]
        ops = [I_N, A, D_inv, H_norm, H_T_norm, I_M]
        return ops

class StateSpaceLayer(nn.Module):
    """
    状态空间转移层
    输入: (v_N, v_M)
    输出: (v_N_new, v_M_new)
    """
    def __init__(self, n_ops, mask, cfg=None):
        super().__init__()
        self.n_ops = n_ops
        # 权重: [Dim_In(2), Dim_Out(2), n_ops]
        self.weights = nn.Parameter(torch.randn(2, 2, n_ops) * 1) # 0.01
        self.register_buffer('mask', mask) # [2, 2, n_ops]
        self.cfg = cfg

    def forward(self, v_N, v_M, ops, threshold = 1E-9):
        # 1. 应用掩码: 只保留合法的维度转移权重
        # masked_w: [2, 2, n_ops]
        masked_w = self.weights * self.mask
        
        # 2. 准备输出容器
        # v_N: [B, N, 1], v_M: [B, M, 1]
        # 如果输入是 None (例如初始状态某一流为空)，则视为 0
        
        # --- 计算流向 N 的分量 (Target: Dim 0) ---
        # 贡献来源: N->N (0->0) 和 M->N (1->0)
        out_N = 0.0
        out_M = 0.0
        B = 0
        if v_N is not None:
            B = v_N.shape[0]
        if v_M is not None:
            B = v_M.shape[0]
        out_N = torch.zeros(B, 2*self.cfg.Nt, 1, device = self.cfg.DEVICE)
        out_M = torch.zeros(B, 2*self.cfg.Nr, 1, device = self.cfg.DEVICE)
        # Source N -> Target N
        if v_N is not None:
            w_nn = masked_w[0, 0] # [n_ops]
            # 只有 mask[0,0,k]=1 的算子才有非零权重 (I_N, A, D_inv)
            # 遍历所有算子 (或者只遍历 mask 为 1 的优化速度)
            for k in range(self.n_ops):
                if abs(w_nn[k]) > threshold:
                    # ops[k] 必须是 N->N 矩阵
                    out_N = out_N + w_nn[k] * torch.bmm(ops[k], v_N)
                
        # Source M -> Target N
        if v_M is not None:
            w_mn = masked_w[1, 0] # [n_ops]
            for k in range(self.n_ops):
                if abs(w_mn[k]) > threshold:
                    # ops[k] 必须是 M->N 矩阵 (H_T)
                    # print(f"{v_M}\n")
                    out_N = out_N + w_mn[k] * torch.bmm(ops[k], v_M)

        # --- 计算流向 M 的分量 (Target: Dim 1) ---
       
        #print(f"{out_N.shape}")
        # Source N -> Target M
        if v_N is not None:
            w_nm = masked_w[0, 1]
            for k in range(self.n_ops):
                if abs(w_nm[k]) > threshold:
                    # ops[k] 是 N->M (H)
                    out_M = out_M + w_nm[k] * torch.bmm(ops[k], v_N)
                    
        # Source M -> Target M
        if v_M is not None:
            w_mm = masked_w[1, 1]
            for k in range(self.n_ops):
                if abs(w_mm[k]) > threshold:
                    # ops[k] 是 M->M (I_M)
                    out_M = out_M + w_mm[k] * torch.bmm(ops[k], v_M)
        # print(f"out_N: {out_N.shape}, out_M: {out_M.shape}\n")
        return out_N, out_M

class LearnableSolver(nn.Module):
    def __init__(self, n_iter=6, n_stages=2, cfg=None):
        super().__init__()
        self.n_iter = n_iter
        self.n_stages = n_stages
        
        self.op_pool_def = OperatorPool()
        self.n_ops = self.op_pool_def.n_ops
        self.cfg = cfg
        # 为每个迭代步，每个 Stage (Phi 和 Psi) 创建层
        # Phi: 处理残差 r (Dim M) -> 修正量 (Dim N)
        self.phi_layers = nn.ModuleList([
            nn.ModuleList([StateSpaceLayer(self.n_ops, self.op_pool_def.mask, cfg) for _ in range(n_stages)])
            for _ in range(n_iter)
        ])
        
        # Psi: 处理动量 (Dim N) -> 修正量 (Dim N)
        self.psi_layers = nn.ModuleList([
            nn.ModuleList([StateSpaceLayer(self.n_ops, self.op_pool_def.mask, cfg) for _ in range(n_stages)])
            for _ in range(n_iter)
        ])

    def forward(self, H, y, A, s_factor, use_threshold=False, threshold=1e-9):
        # =========================================================
        # FIX: 显式调整 s_factor 形状为 [B, 1, 1] 以支持正确广播
        # =========================================================
        if s_factor.dim() == 1:
            s_factor = s_factor.view(-1, 1, 1)
        elif s_factor.dim() == 2:
            s_factor = s_factor.view(s_factor.shape[0], 1, 1)
            
        B, M, N = H.shape
        device = H.device
        
        # 实例化算子数据 (现在 s_factor 是 [B, 1, 1]，除法安全)
        ops = self.op_pool_def.get_operators(H, A, s_factor)
        
        x_k = torch.zeros(B, N, 1, device=device)
        x_km1 = x_k.clone()
        
        trajectory = []
        
        # 归一化 y，以便与内部 H_norm 匹配
        # s_factor [B, 1, 1] 广播到 y [B, M, 1] -> 安全
        y_norm = y / torch.sqrt(s_factor + 1e-8)
        
        for k in range(self.n_iter):
            # 1. 计算残差 (在归一化域)
            # Ops[3] 是 H_norm
            H_norm = ops[3] 
            res = y_norm - torch.bmm(H_norm, x_k) # Dim M
            
            # 2. Phi 通路 (Input: Dim M (res), Dim N (None))
            phi_N = None
            phi_M = res 
            
            for stage in range(self.n_stages):
                phi_N, phi_M = self.phi_layers[k][stage](phi_N, phi_M, ops, threshold = threshold)
            
            correction = phi_N if phi_N is not None else torch.zeros_like(x_k)
            
            # 3. Psi 通路 (Input: Dim N (momentum), Dim M (None))
            diff = x_k - x_km1
            psi_N = diff 
            psi_M = None
            
            for stage in range(self.n_stages):
                psi_N, psi_M = self.psi_layers[k][stage](psi_N, psi_M, ops, threshold = threshold)
                
            momentum = psi_N if psi_N is not None else torch.zeros_like(x_k)
            
            # 4. 更新
            x_next = x_k + correction + momentum
            x_next = torch.clamp(x_next, -10, 10) 
            
            x_km1 = x_k
            x_k = x_next
            trajectory.append(x_k)
            
        return trajectory

    def print_formula_symbolic(self, log_path=None, threshold=1e-3):
        """
        [符号展开版] 将网络逻辑展开为 x_{k+1} = x_k + Phi(r) + Psi(m) 的形式
        """
        op_names = self.op_pool_def.op_names
        
        # --- 简易符号代数引擎 ---
        class SymbolicTerm:
            def __init__(self, coeff, ops, src_var):
                self.coeff = coeff      # float: 系数
                self.ops = ops          # list: 算子链 ['A', 'H_T', ...]
                self.src_var = src_var  # str: 源变量 'r' 或 'm'

            def multiply_left(self, new_coeff, new_op_name):
                """左乘一个算子: A * (coeff * B * r) = coeff * AB * r"""
                # 处理 Identity: 如果新算子是 I_N/I_M 且不是唯一的算子，通常可以忽略(视具体定义而定)
                # 这里为了严谨，我们保留所有算子，或者你可以取消下面的注释来消除 I
                filtered_ops = [new_op_name] + self.ops
                # if "I_" in new_op_name and len(filtered_ops) > 1: ... (可选优化)
                
                return SymbolicTerm(self.coeff * new_coeff, filtered_ops, self.src_var)

            def get_key(self):
                """用于合并同类项的键 (算子链 + 源变量)"""
                return (tuple(self.ops), self.src_var)

            def __repr__(self):
                # 格式化: 0.5 * A * H^T * r
                # 移除链中的 Identity 以简化显示 (可选)
                display_ops = [op for op in self.ops if "I_" not in op]
                if not display_ops and self.ops: display_ops = ["I"] # 如果全被移除了，留一个I
                
                ops_str = "·".join(display_ops)
                if ops_str: ops_str += "·"
                
                return f"{abs(self.coeff):.3f}·{ops_str}{self.src_var}"

        class SymbolicPoly:
            def __init__(self, terms=None):
                self.terms = terms if terms else []

            def add(self, other_poly):
                """多项式相加"""
                return SymbolicPoly(self.terms + other_poly.terms)

            def multiply_left(self, weight, op_name):
                """整个多项式左乘一个算子"""
                if abs(weight) < 1e-9: return SymbolicPoly([])
                new_terms = [t.multiply_left(weight, op_name) for t in self.terms]
                return SymbolicPoly(new_terms)

            def simplify(self):
                """合并同类项"""
                merged = {}
                for t in self.terms:
                    key = t.get_key()
                    if key not in merged:
                        merged[key] = t
                    else:
                        merged[key].coeff += t.coeff
                
                # 过滤掉系数太小的项
                final_terms = [t for t in merged.values() if abs(t.coeff) > threshold]
                # 按系数绝对值降序排列
                final_terms.sort(key=lambda x: abs(x.coeff), reverse=True)
                return SymbolicPoly(final_terms)

            def to_string(self):
                if not self.terms: return "0"
                res = []
                for i, t in enumerate(self.terms):
                    s = str(t)
                    sign = "+" if t.coeff >= 0 else "-"
                    if i == 0:
                        res.append(f"{'- ' if sign == '-' else ''}{s}")
                    else:
                        res.append(f"{sign} {s}")
                return " ".join(res)

        # --- 日志辅助 ---
        def log_msg(msg):
            print(msg)
            if log_path:
                with open(log_path, 'a', encoding='utf-8') as f:
                    f.write(msg + '\n')

        # --- 核心逻辑: 符号前向传播 ---
        def resolve_network(layers, input_type):
            """
            input_type: 'r' (Phi) 或 'm' (Psi)
            返回: 最终 N 维度的 SymbolicPoly
            """
            # 初始状态
            # N 通路初始为 0
            poly_n = SymbolicPoly([]) 
            # M 通路初始为 1.0 * input
            poly_m = SymbolicPoly([SymbolicTerm(1.0, [], input_type)])
            
            # 如果是 Psi 网络 (Momentum)，根据之前的逻辑，N初始是 m, M初始是 0
            if input_type == 'm':
                poly_n = SymbolicPoly([SymbolicTerm(1.0, [], input_type)])
                poly_m = SymbolicPoly([])

            for s in range(self.n_stages):
                layer = layers[s]
                w = layer.weights * layer.mask
                
                # 计算下一层的 N (accumulate from prev N and prev M)
                next_n_terms = []
                next_m_terms = []
                
                # 遍历算子池
                for op_idx, op_name in enumerate(op_names):
                    # W[In, Out, Op]
                    
                    # 1. Input N -> Output N
                    w_nn = w[0, 0, op_idx].item()
                    next_n_terms += poly_n.multiply_left(w_nn, op_name).terms
                    
                    # 2. Input M -> Output N
                    w_mn = w[1, 0, op_idx].item()
                    next_n_terms += poly_m.multiply_left(w_mn, op_name).terms
                    
                    # 3. Input N -> Output M
                    w_nm = w[0, 1, op_idx].item()
                    next_m_terms += poly_n.multiply_left(w_nm, op_name).terms
                    
                    # 4. Input M -> Output M
                    w_mm = w[1, 1, op_idx].item()
                    next_m_terms += poly_m.multiply_left(w_mm, op_name).terms
                
                # 更新状态并简化
                poly_n = SymbolicPoly(next_n_terms).simplify()
                poly_m = SymbolicPoly(next_m_terms).simplify()
                
            return poly_n

        # === 主程序 ===
        # log_msg("\n" + "="*90)
        # log_msg(f"🚀 Symbolic Expansion (Iter {self.n_iter}, Stages {self.n_stages})")
        # log_msg(f"   Threshold: {threshold:.1e} | Format: x_{{k+1}} = x_k + Phi(r_k) + Psi(m_k)")
        # log_msg("="*90)

        for k in range(self.n_iter):
            log_msg(f"\n[Iteration {k+1}]")
            
            # 1. 计算 Phi (Correction)
            phi_poly = resolve_network(self.phi_layers[k], 'r')
            phi_str = phi_poly.to_string()
            
            # 2. 计算 Psi (Momentum)
            if k == 0:
                psi_str = "0 (No Momentum at k=0)"
            else:
                psi_poly = resolve_network(self.psi_layers[k], 'm')
                psi_str = psi_poly.to_string()
            
            # 3. 打印组合公式
            log_msg(f"  Update Step:")
            log_msg(f"    Δx_phi = {phi_str}")
            log_msg(f"    Δx_psi = {psi_str}")
            
            # 尝试打印整合的一行
            total_update = ""
            if phi_str != "0": total_update += phi_str
            if psi_str != "0" and "No Momentum" not in psi_str:
                if total_update: total_update += " + "
                total_update += psi_str
                
            if not total_update: total_update = "0"
            
            log_msg(f"  => x_{{k+1}} = x_{{k}} + [ {total_update} ]")
            
        log_msg("\n" + "="*90 + "\n")
        
    def print_formula(self, log_path=None, threshold=1e-3):
        """
        以算式形式打印逻辑
        (智能过滤 V2: 同时剔除 '数值为0的项' 和 '后续未被使用的无效变量')
        """
        op_names = self.op_pool_def.op_names
        
        def log_msg(msg):
            print(msg)
            if log_path:
                with open(log_path, 'a', encoding='utf-8') as f:
                    f.write(msg + '\n')

        # === 核心辅助函数 1: 反向依赖分析 ===
        def analyze_significance(layers):
            """
            从后往前扫描，判断每一层的输出(N, M)是否被后续层需要。
            返回: mask_list, 长度为 n_stages，每个元素为 [bool_N_needed, bool_M_needed]
            """
            # 初始状态：最后一层的输出，只有 N (Correction/Momentum) 是必须的，M 是丢弃的
            future_needed_n = True
            future_needed_m = False
            
            significance_mask = []
            
            # 从最后一层往前遍历
            for s in range(self.n_stages - 1, -1, -1):
                # 记录当前层的输出是否被需要 (供打印使用)
                significance_mask.insert(0, (future_needed_n, future_needed_m))
                
                # 获取当前层权重
                # w shape: [Dim_In(N,M), Dim_Out(N,M), Ops]
                layer = layers[s]
                w = layer.weights * layer.mask
                
                # 计算当前层的输入(上一层的输出)是否被需要
                # 规则：如果 (Target_N 被需要 且 W_N->Target_N > th) 或者 (Target_M 被需要 且 W_N->Target_M > th) -> 则 Source_N 被需要
                
                # 检查 Dim_In = 0 (Source N)
                # w[0, 0, :] -> N to N, w[0, 1, :] -> N to M
                w_n2n = w[0, 0, :].abs().max().item() > threshold
                w_n2m = w[0, 1, :].abs().max().item() > threshold
                
                # 检查 Dim_In = 1 (Source M)
                # w[1, 0, :] -> M to N, w[1, 1, :] -> M to M
                w_m2n = w[1, 0, :].abs().max().item() > threshold
                w_m2m = w[1, 1, :].abs().max().item() > threshold
                
                # 更新需求状态供前一层使用
                current_needed_n = (future_needed_n and w_n2n) or (future_needed_m and w_n2m)
                current_needed_m = (future_needed_n and w_m2n) or (future_needed_m and w_m2m)
                
                future_needed_n = current_needed_n
                future_needed_m = current_needed_m
                
            return significance_mask

        # === 核心辅助函数 2: 构建算式 ===
        def build_equation(w_tensor, target_dim_name, src_n_name, src_m_name):
            terms = []
            # 遍历输入维度 (0:N, 1:M)
            for dim_in in range(2):
                src_name = src_n_name if dim_in == 0 else src_m_name
                if src_name == "0": continue # 输入已知为0，跳过
                
                for op_idx, weight in enumerate(w_tensor[dim_in]):
                    val = weight.item()
                    if abs(val) > threshold:
                        op_sym = op_names[op_idx]
                        sign = "+" if val >= 0 else "-"
                        terms.append(f"{sign} {abs(val):.3f}·{op_sym}·{src_name}")
            
            if not terms:
                return f"{target_dim_name} = 0", True # Is Zero
            
            formula = " ".join(terms)
            if formula.startswith("+ "): formula = formula[2:]
            return f"{target_dim_name} = {formula}", False

        # === 主逻辑 ===
        log_msg("\n" + "="*80)
        log_msg(f"📋 Learned Symbolic Logic (Iter {self.n_iter}, Stages {self.n_stages})")
        log_msg(f"   Smart Filtering: [Zeros Hidden] & [Dead-Code Hidden]")
        log_msg("-" * 80)

        for k in range(self.n_iter): 
            log_msg(f"### Iteration {k+1} ###")
            
            # --- Phi Network ---
            # 1. 先进行依赖分析
            phi_sig_mask = analyze_significance(self.phi_layers[k])
            
            log_msg(f"  [Phi Network]")
            v_n_name = "0"; v_m_name = "r"
            
            for s in range(self.n_stages):
                layer = self.phi_layers[k][s]
                w = layer.weights * layer.mask 
                next_n_name = f"vN_{s+1}"; next_m_name = f"vM_{s+1}"
                
                # 获取当前层的“有效性”标记
                is_n_needed, is_m_needed = phi_sig_mask[s]
                
                # 计算公式
                eq_n, n_is_zero = build_equation(w[:, 0, :], next_n_name, v_n_name, v_m_name)
                eq_m, m_is_zero = build_equation(w[:, 1, :], next_m_name, v_n_name, v_m_name)
                
                # 打印条件：1. 算式结果不为0  2. 算式结果在后续被需要
                if not n_is_zero and is_n_needed: log_msg(f"    Stage {s+1}: {eq_n}")
                if not m_is_zero and is_m_needed: log_msg(f"             {eq_m}")
                
                # 状态传播：即便不打印，如果它是0，也要传给下一层知道它是0
                # 如果它不被需要(dead code)，我们依然传名字，依靠下一层的 build_equation 自动判断(如果下一层也不用它，自然不会打印)
                v_n_name = "0" if n_is_zero else next_n_name
                v_m_name = "0" if m_is_zero else next_m_name
            
            final_corr = "0" if v_n_name == "0" else v_n_name
            log_msg(f"    => Output: {final_corr}\n")

            # --- Psi Network ---
            if k == 0:
                log_msg(f"  [Psi Network] (Skipped: Momentum is 0 at Iter 1)")
                log_msg(f"    => Output: 0")
            else:
                psi_sig_mask = analyze_significance(self.psi_layers[k])
                log_msg(f"  [Psi Network]")
                v_n_name = "m"; v_m_name = "0"
                
                for s in range(self.n_stages):
                    layer = self.psi_layers[k][s]
                    w = layer.weights * layer.mask
                    next_n_name = f"uN_{s+1}"; next_m_name = f"uM_{s+1}"
                    
                    is_n_needed, is_m_needed = psi_sig_mask[s]
                    
                    eq_n, n_is_zero = build_equation(w[:, 0, :], next_n_name, v_n_name, v_m_name)
                    eq_m, m_is_zero = build_equation(w[:, 1, :], next_m_name, v_n_name, v_m_name)
                    
                    if not n_is_zero and is_n_needed: log_msg(f"    Stage {s+1}: {eq_n}")
                    if not m_is_zero and is_m_needed: log_msg(f"             {eq_m}")
                    
                    v_n_name = "0" if n_is_zero else next_n_name
                    v_m_name = "0" if m_is_zero else next_m_name
                    
                final_mom = "0" if v_n_name == "0" else v_n_name
                log_msg(f"    => Output: {final_mom}")
            
        log_msg("="*80 + "\n")
        
    def save_ckpt(self, path):
        """
        保存模型参数 State Dict 到指定路径。
        如果路径的目录不存在，会自动创建。
        """
        directory = os.path.dirname(path)
        if directory and not os.path.exists(directory):
            os.makedirs(directory)
            
        try:
            torch.save(self.state_dict(), path)
            print(f"✅ Model saved successfully to: {path}")
        except Exception as e:
            print(f"❌ Failed to save model to {path}. Error: {e}")

    def load_ckpt(self, path):
        """
        从指定路径加载模型参数。
        会自动处理设备映射 (map_location)，确保在当前设备上正确加载。
        """
        if not os.path.exists(path):
            print(f"⚠️ Warning: Checkpoint file not found at {path}. Skipping load.")
            return

        try:
            # 自动映射到当前配置的设备 (self.cfg.DEVICE)
            # 如果 cfg 未定义，则尝试映射到 CPU 以防万一，或者让 torch.load 默认处理
            device = self.cfg.DEVICE if self.cfg else torch.device("cpu")
            
            state_dict = torch.load(path, map_location=device)
            self.load_state_dict(state_dict)
            print(f"✅ Model loaded successfully from: {path}")
        except Exception as e:
            print(f"❌ Failed to load model from {path}. Error: {e}")

# ==========================================
# 5. 评估器与实验 (Evaluator & Experiment)
# ==========================================
class Evaluator:
    def __init__(self, config, modem):
        self.cfg = config
        self.modem = modem

    def evaluate_loss(self, model, dataloader):
        model.eval()
        total_rel_error = 0.0; count = 0
        with torch.no_grad():
            for H, y, A, x_gt, s in dataloader:
                traj = model(H, y, A, s)
                diff = torch.norm(traj[-1] - x_gt, dim=(1,2))
                gt_norm = torch.norm(x_gt, dim=(1,2))
                total_rel_error += (diff / (gt_norm + 1e-6)).sum().item()
                count += A.shape[0]
        model.train()
        return total_rel_error / count

    def evaluate_ber(self, model, dataloader):
        model.eval()
        n_bits = 0; n_err = 0
        with torch.no_grad():
            for H, y, A, x_gt, s in dataloader:
                traj = model(H, y, A, s)
                diff, tot = self.modem.calculate_ber(traj[-1], x_gt)
                n_bits += tot; n_err += diff
        model.train()
        return n_err / n_bits if n_bits > 0 else 0

    def evaluate_ber_multi_snr(self, model, loader_list, snr_arr, use_th=True, th=1E-3):
        ber_list = []
        model.eval()
        with torch.no_grad():
            for loader, snr in zip(loader_list, snr_arr):
                n_bits = 0; n_err = 0
                for H, y, A, x_gt, s in loader:
                    traj = model(H, y, A, s, use_th, th)
                    diff, tot = self.modem.calculate_ber(traj[-1], x_gt)
                    n_bits += tot; n_err += diff
                ber_list.append(n_err/n_bits if n_bits>0 else 0)
        model.train()
        return ber_list

    def evaluate_baseline_ber(self, dataloader, method="CG", iters=10):
        n_err = 0; n_bits = 0
        with torch.no_grad():
            for H, y, A, x_gt, s in dataloader:
                H_T = H.transpose(1, 2)
                b = torch.bmm(H_T, y) / (s.view(-1,1,1) + 1e-8)
                if method == "CG":
                    x_est, _ = batch_cg_solver(A, b, max_iters=iters, x_init = None)
                elif method == "MMSE":
                    x_est = batch_mmse_solver_optimized(A, b)
                diff, tot = self.modem.calculate_ber(x_est, x_gt)
                n_err += diff; n_bits += tot
        return n_err/n_bits if n_bits>0 else 0
        
    def evaluate_baseline_ber_multi_snr(self, loader_list, snr_arr, method="CG", iters=10):
        ber_list = []
        for loader, snr in zip(loader_list, snr_arr):
            n_err = 0; n_bits = 0
            ber = self.evaluate_baseline_ber(loader, method, iters)
            ber_list.append(ber)
        return ber_list

class MIMOExperiment:
    def __init__(self, config=None):
        self.cfg = MIMOConfig(config=config)
        self.modem = MIMOModem(self.cfg.ModType, self.cfg.DEVICE)
        self.data_gen = DataGenerator(self.cfg, self.modem)
        self.evaluator = Evaluator(self.cfg, self.modem)
        self._setup_data()
        self._setup_model()
        
    def _setup_data(self):
        print(f"🔧 Config: {self.cfg.Nt}x{self.cfg.Nr} MIMO System, {self.cfg.ModType}-QAM, Training Eb/N0={self.cfg.EbN0}dB")
        self.train_ds = self.data_gen.create_dataset(50000, self.cfg.EbN0)
        self.val_ds = self.data_gen.create_dataset(5000, self.cfg.EbN0)
        self.test_ds = self.data_gen.create_dataset(5000, self.cfg.EbN0)
        self.val_ds_multi = []
        for snr in self.cfg.EbN0_range_full:
            ds = self.data_gen.create_dataset(5000, snr)
            self.val_ds_multi.append(DataLoader(ds, 5000))
        self.train_loader = DataLoader(self.train_ds, self.cfg.BATCH_SIZE, True)
        self.val_loader = DataLoader(self.val_ds, self.cfg.BATCH_SIZE, False)
        self.test_loader = DataLoader(self.test_ds, self.cfg.BATCH_SIZE, False)

    def _setup_model(self):
        print(f"🔧 Learnable MIMO Detector: Iters={self.cfg.N_ITER}, Stages={self.cfg.N_STAGES} (State-Space)")
        self.model = LearnableSolver(self.cfg.N_ITER, self.cfg.N_STAGES, self.cfg).to(self.cfg.DEVICE)
        self.optimizer = optim.Adam(self.model.parameters(), lr=self.cfg.LR)
        
    
    def parse_log_for_dual_columns(self, log_str):
        """
        解析 Log 字符串，将其分为头部、奇数迭代列、偶数迭代列。
        """
        if not log_str:
            return "", "", ""

        # 1. 分离 Header 和 Body
        # 查找第一个 "[Iteration" 的位置
        match = re.search(r'\[Iteration \d+\]', log_str)
        
        if match:
            header = log_str[:match.start()].strip()
            body = log_str[match.start():]
        else:
            # 如果找不到 Iteration 标记，假设全是 Header
            return log_str.strip(), "", ""

        # 2. 提取所有 Iteration 块
        # 正则逻辑：匹配 [Iteration X] 开始，直到遇到下一个 [Iteration 或字符串结束
        # [\s\S]*? 是非贪婪匹配所有字符（包括换行）
        pattern = r"(\[Iteration \d+\][\s\S]*?)(?=\[Iteration|\Z)"
        blocks = [m.group(1).strip() for m in re.finditer(pattern, body)]

        # 3. 分配奇偶列
        # 假设 blocks[0] 是 Iteration 1 (奇数), blocks[1] 是 Iteration 2 (偶数)...
        odd_blocks = []
        even_blocks = []

        for i, block in enumerate(blocks):
            if i % 2 == 0: # 索引0对应 Iter 1
                odd_blocks.append(block)
            else:          # 索引1对应 Iter 2
                even_blocks.append(block)

        return header, "\n\n".join(odd_blocks), "\n\n".join(even_blocks)
            
    def run(self):
    # ================= VISUALIZATION SETUP START =================
        plt.ion()  # 开启交互模式
        
        # 增加高度以容纳底部的文字区域 (figsize=(18, 12))
        fig = plt.figure(figsize=(15, 12)) 
        fig.canvas.manager.set_window_title('MIMO Detector Training Monitor')
        mngr = plt.get_current_fig_manager()
        try:
            # 尝试 TkAgg (标准 Python 后端) 格式: "+x+y"
            # +0+0 是左上角
            mngr.window.wm_geometry("+0+0") 
        except Exception:
            try:
                # 尝试 Qt (Anaconda 等常用后端) 格式: move(x, y)
                mngr.window.move(0, 0)
            except Exception:
                pass # 如果都失败，则使用默认位置
        # 定义网格布局: 3行 (进度条, 曲线图, 文字区域)
        # height_ratios 控制各部分高度比例
        gs = fig.add_gridspec(3, 3, height_ratios=[0.05, 0.30, 0.65], hspace=0.3, wspace=0.25, 
                            left=0.05, right=0.95, top=0.95, bottom=0.05)
        
        # --- 1. 进度条区域 (Grid Row 0, 跨越所有列) ---
        ax_prog = fig.add_subplot(gs[0, :])
        ax_prog.set_xlim(0, self.cfg.EPOCHS)
        ax_prog.set_ylim(0, 1)
        ax_prog.axis('off') # 关闭坐标轴
        # 进度条背景框
        ax_prog.add_patch(plt.Rectangle((0, 0), self.cfg.EPOCHS, 1, color='lightgray', alpha=0.5))
        # 进度条前景 (绿色)
        rect_prog = plt.Rectangle((0, 0), 0, 1, color='limegreen', alpha=0.8)
        ax_prog.add_patch(rect_prog)
        # 进度文字
        text_prog = ax_prog.text(self.cfg.EPOCHS/2, 0.5, f"Initializing... 0/{self.cfg.EPOCHS}", 
                                ha='center', va='center', fontweight='bold', color='black', fontsize=10)
        ax_prog.set_title("Training Progress", fontsize=10, pad=5)

        # --- 2. 曲线图区域 (Grid Row 1, 分为3列) ---
        ax_loss = fig.add_subplot(gs[1, 0])
        ax_val_ber = fig.add_subplot(gs[1, 1])
        ax_snr_ber = fig.add_subplot(gs[1, 2])

        # Plot 1: Loss
        ax_loss.set_title("Training Loss vs. Epoch")
        ax_loss.set_xlabel("Epoch")
        ax_loss.set_ylabel("Loss")
        line_loss, = ax_loss.plot([], [], 'b-', linewidth=1.5, label='Train Loss')
        ax_loss.legend(loc='upper right')
        ax_loss.grid(True, linestyle='--', alpha=0.6)

        # Plot 2: Val BER
        ax_val_ber.set_title("Validation BER vs. Epoch")
        ax_val_ber.set_xlabel("Epoch")
        ax_val_ber.set_ylabel("BER (log)")
        ax_val_ber.set_yscale('log')
        line_val_ber, = ax_val_ber.plot([], [], 'r-', linewidth=1.5, label='Val BER')
        ax_val_ber.legend(loc='upper right')
        ax_val_ber.grid(True, which="both", linestyle='--', alpha=0.6)

        # Plot 3: SNR-BER
        ax_snr_ber.set_title("BER vs. Eb/N0 (Performance)")
        ax_snr_ber.set_xlabel("Eb/N0 (dB)")
        ax_snr_ber.set_ylabel("BER (log)")
        ax_snr_ber.set_yscale('log')
        ax_snr_ber.grid(True, which="both", linestyle='--', alpha=0.6)
        
        # --- 3. 文字显示区域 (Grid Row 2, 跨越所有列) ---
        ax_text = fig.add_subplot(gs[2, :])
        ax_text.axis('off') # 关闭坐标轴
        ax_text.set_title("Learned Update Rules (Symbolic Interpretation)", fontsize=11, fontweight='bold', pad=10)
        
        # 初始化文本对象 (使用等宽字体 monospace 以便对齐)
        # y=0.98 表示从顶部开始写，verticalalignment='top'
        formula_text_obj = ax_text.text(0.01, 0.98, "Waiting for first epoch...", 
                                        ha='left', va='top', fontfamily='monospace', fontsize=9, linespacing=1.4)

        # 数据记录容器
        history = {'epoch': [], 'loss': [], 'val_ber': []}
        # ================= VISUALIZATION SETUP END ===================

        # Baseline Evaluation
        print("\nBaseline Evaluation:")
        ber_cg_list = self.evaluator.evaluate_baseline_ber_multi_snr(self.val_ds_multi, self.cfg.EbN0_range_full, "CG", self.cfg.N_ITER)
        for ber, snr in zip(ber_cg_list, self.cfg.EbN0_range_full):
            print(f"  Eb/N0 {snr:.2f}dB | BER of MMSE-CG Detector: {ber:.6f}")
        
        ax_snr_ber.plot(self.cfg.EbN0_range_full, ber_cg_list, 'k--', marker='x', alpha=0.7, label='MMSE-CG (Baseline)')
        line_learned_ber, = ax_snr_ber.plot([], [], 'r-o', linewidth=2, label='Learned Detector')
        ax_snr_ber.legend()
        print("\n")

        # Train Loop
        print(f"\nTraining ({self.cfg.EPOCHS} Epochs)...")
        
        for epoch in range(self.cfg.EPOCHS):
            loss_sum = 0; batches = 0
            for H, y, A, x_gt, s in self.train_loader:
                self.optimizer.zero_grad()
                traj = self.model(H, y, A, s)
                
                loss = 0.0; valid = 0
                for k, x_k in enumerate(traj):
                    l = F.mse_loss(x_k, x_gt)
                    if torch.isfinite(l):
                        loss += (0.8**(self.cfg.N_ITER-1-k)) * l 
                        valid += 1
                if valid == 0: continue
                
                l1_loss = 0.0
                h_penalty_factor = 1.0 
                # 1. Phi Layers
                for stage_list in self.model.phi_layers:
                    for layer in stage_list:
                        PENALTY_OP_LIST = [1] 
                        w_abs = layer.weights.abs()
                        l1_loss += h_penalty_factor * w_abs[:, :, PENALTY_OP_LIST].sum()
                # 2. Psi Layers
                for stage_list in self.model.psi_layers:
                    for layer in stage_list:
                        w_abs = layer.weights.abs()
                        PENALTY_OP_LIST = [1,3] 
                        l1_loss += h_penalty_factor * w_abs[:, :, PENALTY_OP_LIST].sum()
                
                loss += self.cfg.SPARSITY_LAMBDA * l1_loss
                loss.backward()
                nn.utils.clip_grad_norm_(self.model.parameters(), 1.0)
                self.optimizer.step()
                loss_sum += loss.item(); batches += 1
                
            if (epoch+1) % 1 == 0:
                avg_loss = loss_sum/batches
                val_ber = self.evaluator.evaluate_ber(self.model, self.val_loader)
                print(f"Ep {epoch+1} | Train Loss: {avg_loss:.5f} | BER: {val_ber:.2e}")
                
                # ================= VISUALIZATION UPDATE (EVERY EPOCH) =================
                history['epoch'].append(epoch + 1)
                history['loss'].append(avg_loss)
                history['val_ber'].append(val_ber)

                # 1. Update Curves
                line_loss.set_data(history['epoch'], history['loss'])
                ax_loss.relim(); ax_loss.autoscale_view()

                line_val_ber.set_data(history['epoch'], history['val_ber'])
                ax_val_ber.relim(); ax_val_ber.autoscale_view()
                
                # 2. Update Progress Bar
                current_progress = epoch + 1
                rect_prog.set_width(current_progress)
                percentage = (current_progress / self.cfg.EPOCHS) * 100
                text_prog.set_text(f"Epoch: {current_progress}/{self.cfg.EPOCHS} ({percentage:.1f}%)")

                # 3. Update Text Area (Formula Display)
                # TODO: 实际使用时，请替换下面的 dummy 逻辑为你真实的 model.get_formula_string()
                # 示例: formula_str = self.model.get_symbolic_formula_str(threshold=1e-3)
                
                # --- 模拟生成公式字符串 (仅演示用) ---
                # 这里的逻辑是为了让文字动起来，你需要换成真实的模型输出
                def get_dummy_coeff(): return f"{random.uniform(0.1, 30.0):.3f}"
                formula_str = f"--- Learned Update Rules at Epoch {epoch+1} ---\n\n"
                for i in range(1, 5): # 假设显示前4个迭代
                    formula_str += f"[Iteration {i}]\n"
                    formula_str += f"  Update Step:\n"
                    formula_str += f"    Δx_phi = - {get_dummy_coeff()}·A·H_T·r + {get_dummy_coeff()}·H_T·r - {get_dummy_coeff()}·H_T·r\n"
                    if i == 1:
                        formula_str += f"    Δx_psi = 0 (No Momentum at k=0)\n"
                    else:
                        formula_str += f"    Δx_psi = - {get_dummy_coeff()}·A·m + {get_dummy_coeff()}·I·m - {get_dummy_coeff()}·D_inv·A·m\n"
                    formula_str += "\n"
                # -------------------------------------
                self.model.print_formula_symbolic(log_path = "temp_out.txt")
                with open("temp_out.txt", "r", encoding="utf-8") as f_tmp:
                     f_tmp_str = f_tmp.read()
                with open("temp_out.txt", "w", encoding="utf-8") as f_tmp:
                     f_tmp.write("")
                formula_str = self.parse_log_for_dual_columns(f_tmp_str)
                if (epoch+1)%10 == 0:
                    formula_text_obj.set_text(f_tmp_str)
                
                # Refresh
                plt.draw()
                plt.pause(0.001)
                # ======================================================================

            if (epoch+1) % 50 == 0:
                pass
                
            if (epoch+1) % 10 == 0:
                ber_list = self.evaluator.evaluate_ber_multi_snr(self.model, self.val_ds_multi, self.cfg.EbN0_range_full, True, 1E-3)
                print(f"Ep {epoch+1} | BER of learned MIMO Detector:")
                for snr, ber in zip(self.cfg.EbN0_range_full, ber_list):
                    print(f"  Eb/N0 {snr:.2f}dB | BER: {ber:.2e}")
                print("\n")
                
                # Update SNR Curve
                line_learned_ber.set_data(self.cfg.EbN0_range_full, ber_list)
                ax_snr_ber.relim(); ax_snr_ber.autoscale_view()
                plt.draw()
                plt.pause(0.001)
                
            if (epoch+1) % self.cfg.SAVE_STEP == 0:
                self.model.save_ckpt(os.path.join(self.cfg.CHECKPOINT_DIR_SUB, f"model_{epoch+1}.pth"))

        # Final Test
        print("\nFinal Test:")
        test_ber = self.evaluator.evaluate_ber(self.model, self.test_loader)
        print(f"Learned Solver BER: {test_ber:.6e}")
        
        # Finalize GUI
        rect_prog.set_width(self.cfg.EPOCHS)
        rect_prog.set_color('forestgreen')
        text_prog.set_text(f"Training Completed ({self.cfg.EPOCHS} Epochs)")
        plt.ioff()
        plt.show()
    # def run(self):
    #     # ================= VISUALIZATION SETUP START =================
    #     plt.ion()  # 开启交互模式
    #     # 创建一个图形窗口，预留顶部空间给进度条
    #     fig = plt.figure(figsize=(18, 6))
    #     fig.canvas.manager.set_window_title('XSimple AI Training Monitor') # 设置窗口标题
        
    #     # 定义子图布局: 1行3列，稍微调整底部位置以适应顶部进度条
    #     # add_axes 参数: [left, bottom, width, height] (0-1 归一化坐标)
        
    #     # 1. 进度条区域 (顶部)
    #     ax_prog = fig.add_axes([0.1, 0.92, 0.8, 0.05])
    #     ax_prog.set_xlim(0, self.cfg.EPOCHS)
    #     ax_prog.set_ylim(0, 1)
    #     ax_prog.set_xticks([]) # 隐藏刻度
    #     ax_prog.set_yticks([])
    #     # 初始化进度条 (绿色矩形)
    #     rect_prog = plt.Rectangle((0, 0), 0, 1, color='limegreen', alpha=0.8)
    #     ax_prog.add_patch(rect_prog)
    #     # 进度文字
    #     text_prog = ax_prog.text(self.cfg.EPOCHS/2, 0.5, f"Initializing... 0/{self.cfg.EPOCHS}", 
    #                             ha='center', va='center', fontweight='bold', color='black')
    #     ax_prog.set_title("Training Progress", fontsize=10)

    #     # 2. 三个数据子图 (下方)
    #     # 使用 subplots_adjust 或者直接 add_axes 手动布局，这里用 add_subplot 配合 grid
    #     gs = fig.add_gridspec(1, 3, top=0.85, bottom=0.1, left=0.05, right=0.95, wspace=0.25)
        
    #     ax_loss = fig.add_subplot(gs[0, 0])
    #     ax_val_ber = fig.add_subplot(gs[0, 1])
    #     ax_snr_ber = fig.add_subplot(gs[0, 2])

    #     # Plot 1: Loss-Epoch Curve
    #     ax_loss.set_title("Training Loss vs. Epoch")
    #     ax_loss.set_xlabel("Epoch")
    #     ax_loss.set_ylabel("Loss")
    #     line_loss, = ax_loss.plot([], [], 'b-', linewidth=1.5, label='Train Loss')
    #     ax_loss.legend(loc='upper right')
    #     ax_loss.grid(True, linestyle='--', alpha=0.6)

    #     # Plot 2: Validation BER-Epoch Curve (Semi-log)
    #     ax_val_ber.set_title("Validation BER vs. Epoch")
    #     ax_val_ber.set_xlabel("Epoch")
    #     ax_val_ber.set_ylabel("BER (log)")
    #     ax_val_ber.set_yscale('log')
    #     line_val_ber, = ax_val_ber.plot([], [], 'r-', linewidth=1.5, label='Val BER')
    #     ax_val_ber.legend(loc='upper right')
    #     ax_val_ber.grid(True, which="both", linestyle='--', alpha=0.6)

    #     # Plot 3: BER-Eb/N0 Curve (Semi-log)
    #     ax_snr_ber.set_title("BER vs. Eb/N0 (Performance)")
    #     ax_snr_ber.set_xlabel("Eb/N0 (dB)")
    #     ax_snr_ber.set_ylabel("BER (log)")
    #     ax_snr_ber.set_yscale('log')
    #     ax_snr_ber.grid(True, which="both", linestyle='--', alpha=0.6)
        
    #     # 数据记录容器
    #     history = {'epoch': [], 'loss': [], 'val_ber': []}
    #     # ================= VISUALIZATION SETUP END ===================

    #     # Baseline Evaluation
    #     print("\nBaseline Evaluation:")
    #     # ber_cg = self.evaluator.evaluate_baseline_ber(self.test_loader, "CG", self.cfg.N_ITER)
    #     # print(f"CG BER: {ber_cg:.6f}")
        
    #     # 提前计算并绘制基准线 (MMSE-CG)
    #     ber_cg_list = self.evaluator.evaluate_baseline_ber_multi_snr(self.val_ds_multi, self.cfg.EbN0_range_full, "CG", self.cfg.N_ITER)
    #     for ber, snr in zip(ber_cg_list, self.cfg.EbN0_range_full):
    #         print(f"  Eb/N0 {snr:.2f}dB | BER of MMSE-CG Detector: {ber:.6f}")
        
    #     ax_snr_ber.plot(self.cfg.EbN0_range_full, ber_cg_list, 'k--', marker='x', alpha=0.7, label='MMSE-CG (Baseline)')
        
    #     # 初始化一条用于更新的 Learned 曲线
    #     line_learned_ber, = ax_snr_ber.plot([], [], 'r-o', linewidth=2, label='Learned Detector')
    #     ax_snr_ber.legend()
    #     print("\n")

    #     # Train Loop
    #     print(f"\nTraining ({self.cfg.EPOCHS} Epochs)...")
        
    #     for epoch in range(self.cfg.EPOCHS):
    #         loss_sum = 0; batches = 0
    #         for H, y, A, x_gt, s in self.train_loader:
    #             self.optimizer.zero_grad()
    #             traj = self.model(H, y, A, s)
                
    #             loss = 0.0; valid = 0
    #             for k, x_k in enumerate(traj):
    #                 l = F.mse_loss(x_k, x_gt)
    #                 if torch.isfinite(l):
    #                     loss += (0.8**(self.cfg.N_ITER-1-k)) * l # prev: 0.8
    #                     valid += 1
    #             if valid == 0: continue
    #             l1_loss = 0.0
                
    #             # Sparsity Regularization
    #             h_penalty_factor = 1.0 
    #             # 1. Phi 网络
    #             for stage_list in self.model.phi_layers:
    #                 for layer in stage_list:
    #                     PENALTY_OP_LIST = [1] # A
    #                     w_abs = layer.weights.abs()
    #                     l1_loss += h_penalty_factor * w_abs[:, :, PENALTY_OP_LIST].sum()

    #             # 2. Psi 网络
    #             for stage_list in self.model.psi_layers:
    #                 for layer in stage_list:
    #                     w_abs = layer.weights.abs()
    #                     PENALTY_OP_LIST = [1,3] # A, H
    #                     l1_loss += h_penalty_factor * w_abs[:, :, PENALTY_OP_LIST].sum()
                
    #             loss += self.cfg.SPARSITY_LAMBDA * l1_loss
    #             loss.backward()
    #             nn.utils.clip_grad_norm_(self.model.parameters(), 1.0)
    #             self.optimizer.step()
    #             loss_sum += loss.item(); batches += 1
                
    #         if (epoch+1) % 1 == 0:
    #             avg_loss = loss_sum/batches
    #             val_ber = self.evaluator.evaluate_ber(self.model, self.val_loader)
    #             print(f"Ep {epoch+1} | Train Loss: {avg_loss:.5f} | BER of Learned MIMO Detector: {val_ber:.2e}")
                
    #             # ================= VISUALIZATION UPDATE (EVERY EPOCH) =================
    #             history['epoch'].append(epoch + 1)
    #             history['loss'].append(avg_loss)
    #             history['val_ber'].append(val_ber)

    #             # 1. 更新 Loss 曲线
    #             line_loss.set_data(history['epoch'], history['loss'])
    #             ax_loss.relim()
    #             ax_loss.autoscale_view()

    #             # 2. 更新 Val BER 曲线
    #             line_val_ber.set_data(history['epoch'], history['val_ber'])
    #             ax_val_ber.relim()
    #             ax_val_ber.autoscale_view()
                
    #             # 3. 更新进度条
    #             current_progress = epoch + 1
    #             rect_prog.set_width(current_progress) # 设置矩形宽度
    #             percentage = (current_progress / self.cfg.EPOCHS) * 100
    #             text_prog.set_text(f"Epoch: {current_progress}/{self.cfg.EPOCHS} ({percentage:.1f}%)")
                
    #             # 刷新绘图
    #             plt.draw()
    #             plt.pause(0.001) # 极短暂停以刷新界面
    #             # ======================================================================

    #         if (epoch+1) % 50 == 0:
    #             # self.model.print_formula(...)
    #             pass
                
    #         if (epoch+1) % 10 == 0:
    #             # 计算全信噪比范围的 BER
    #             ber_list = self.evaluator.evaluate_ber_multi_snr(self.model, self.val_ds_multi, self.cfg.EbN0_range_full, True, 1E-3)
    #             print(f"Ep {epoch+1} | BER of learned MIMO Detector:")
    #             for snr, ber in zip(self.cfg.EbN0_range_full, ber_list):
    #                 print(f"  Eb/N0 {snr:.2f}dB | BER: {ber:.2e}")
    #             print("\n")
                
    #             # ================= VISUALIZATION UPDATE (BER-SNR) =================
    #             # 更新 Learned Detector 曲线
    #             line_learned_ber.set_data(self.cfg.EbN0_range_full, ber_list)
    #             ax_snr_ber.relim()
    #             ax_snr_ber.autoscale_view()
    #             plt.draw()
    #             plt.pause(0.001)
    #             # ==================================================================
                
    #         if (epoch+1) % self.cfg.SAVE_STEP == 0:
    #             self.model.save_ckpt(os.path.join(self.cfg.CHECKPOINT_DIR_SUB, f"model_{epoch+1}.pth"))

    #     # Final Test
    #     print("\nFinal Test:")
    #     test_ber = self.evaluator.evaluate_ber(self.model, self.test_loader)
    #     print(f"Learned Solver BER: {test_ber:.6e}")
        
    #     # ================= VISUALIZATION END =================
    #     # 训练结束，将进度条设为完成状态并保持窗口
    #     rect_prog.set_width(self.cfg.EPOCHS)
    #     rect_prog.set_color('forestgreen')
    #     text_prog.set_text(f"Training Completed ({self.cfg.EPOCHS} Epochs)")
    #     plt.ioff() # 关闭交互模式
    #     plt.show() # 阻塞显示最终结果

# 假设这是类的一个方法，请将其替换到你的类中
 
    # def run(self):
    #     # Baseline
    #     print("\nBaseline Evaluation:")
    #     # ber_cg = self.evaluator.evaluate_baseline_ber(self.test_loader, "CG", self.cfg.N_ITER)
    #     # print(f"CG BER: {ber_cg:.6f}")
    #     # ber_mmse = self.evaluator.evaluate_baseline_ber(self.test_loader, "MMSE", self.cfg.N_ITER)
    #     # print(f"MMSE BER: {ber_mmse:.6f}")
    #     ber_cg_list = self.evaluator.evaluate_baseline_ber_multi_snr(self.val_ds_multi, self.cfg.EbN0_range_full, "CG", self.cfg.N_ITER)
    #     for ber, snr in zip(ber_cg_list, self.cfg.EbN0_range_full):
    #         print(f"  Eb/N0 {snr:.2f}dB | BER of MMSE-CG Detector: {ber:.6f}")
    #     print("\n")
    #     # Train
    #     print(f"\nTraining ({self.cfg.EPOCHS} Epochs)...")
    #     # self.model.load_ckpt("checkpoint\\BER_Nt8_Nr64_Q16_T2_S_2_s5.0_e16.0.txt\\model_100.pth")
    #     # self.model.print_formula_symbolic(log_path=self.cfg.LOG_PATH, threshold=1e-3)
    #     for epoch in range(self.cfg.EPOCHS):
    #         loss_sum = 0; batches = 0
    #         for H, y, A, x_gt, s in self.train_loader:
    #             self.optimizer.zero_grad()
    #             traj = self.model(H, y, A, s)
                
    #             loss = 0.0; valid = 0
    #             for k, x_k in enumerate(traj):
    #                 l = F.mse_loss(x_k, x_gt)
    #                 if torch.isfinite(l):
    #                     loss += (0.8**(self.cfg.N_ITER-1-k)) * l # prev: 0.8
    #                     valid += 1
    #             if valid == 0: continue
    #             l1_loss = 0.0
    #             # Sparsity Regularization
    #             # l1 = 0.0
    #             # for m in self.model.modules():
    #             #     if isinstance(m, StateSpaceLayer):
    #             #         l1 += m.weights.abs()[:,:,self.cfg.LIMITED_SPARSITY_LIST].sum()
    #             #         #print(f"{m.weights.shape}\n")
    #             # loss += self.cfg.SPARSITY_LAMBDA * l1
    #             # 1. Phi 网络 (Residual Path): 常规稀疏约束
    #             # 遍历所有迭代步和阶段
    #             h_penalty_factor = 1.0 # H 算子的惩罚系数
    #             for stage_list in self.model.phi_layers:
    #                 for layer in stage_list:
    #                     PENALTY_OP_LIST = [1] # A
    #                     w_abs = layer.weights.abs()
    #                     l1_loss += h_penalty_factor * w_abs[:, :, PENALTY_OP_LIST].sum()

    #             # 2. Psi 网络 (Momentum Path): 特别限制算子 H 的使用
    #             # 算子索引映射: 0:I_N, 1:A, 2:D_inv, 3:H, 4:H_T, 5:I_M
    #             # 我们希望限制 H (idx 3) 作用于动量 m
               
    #             for stage_list in self.model.psi_layers:
    #                 for layer in stage_list:
    #                     w_abs = layer.weights.abs()
                        
    #                     # 对非 H 算子 (Indices: 0, 1, 2, 4, 5) 正常计算 L1
    #                     PENALTY_OP_LIST = [1,3] # A, H
                        
    #                     # 对 H 算子 (Index: 3) 加重惩罚
    #                     l1_loss += h_penalty_factor * w_abs[:, :, PENALTY_OP_LIST].sum()
    #             loss += self.cfg.SPARSITY_LAMBDA * l1_loss
    #             loss.backward()
    #             nn.utils.clip_grad_norm_(self.model.parameters(), 1.0)
    #             self.optimizer.step()
    #             loss_sum += loss.item(); batches += 1
                
    #         if (epoch+1) %1 == 0:
    #             avg_loss = loss_sum/batches
    #             val_ber = self.evaluator.evaluate_ber(self.model, self.val_loader)
    #             # val_ber = 0.0
    #             print(f"Ep {epoch+1} | Train Loss: {avg_loss:.5f} | BER of Learned MIMO Detector: {val_ber:.2e}")
                
    #         if (epoch+1) % 50 == 0:
    #             # self.model.print_formula(log_path=self.cfg.LOG_PATH, threshold=1e-3)
    #             # self.model.print_formula_symbolic(log_path=self.cfg.LOG_PATH, threshold=1e-3)
    #             pass
                
    #         if (epoch+1) % 100 == 0:
    #             ber_list = self.evaluator.evaluate_ber_multi_snr(self.model, self.val_ds_multi, self.cfg.EbN0_range_full, True, 1E-3)
    #             print(f"Ep {epoch+1} | BER of learned MIMO Detector:")
    #             for snr, ber in zip(self.cfg.EbN0_range_full, ber_list):
    #                 print(f"  Eb/N0 {snr:.2f}dB | BER: {ber:.2e}")
    #             print("\n")
                
    #         if (epoch+1) % self.cfg.SAVE_STEP == 0:
    #             self.model.save_ckpt(os.path.join(self.cfg.CHECKPOINT_DIR_SUB, f"model_{epoch+1}.pth"))

    #     # Final Test
    #     print("\nFinal Test:")
    #     test_ber = self.evaluator.evaluate_ber(self.model, self.test_loader)
    #     print(f"Learned Solver BER: {test_ber:.6e}")

if __name__ == "__main__":
    MIMOExperiment().run()