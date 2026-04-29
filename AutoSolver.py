import torch
import torch.nn as nn
import torch.nn.functional as F
import torch.optim as optim
from torch.utils.data import TensorDataset, DataLoader
from baseline_solvers import sgd_linear_solver_explicit
from baseline_solvers import sgd_kaczmarz_solver
from baseline_solvers import evaluate_baseline_solver

# ==========================================
# 1. 算子库生成器 (不变)
# ==========================================
class OperatorPool:
    def __init__(self, use_inverse=False):
        self.use_inverse = use_inverse

    def get_operators(self, A):
        B, N, _ = A.shape
        device = A.device
        
        I = torch.eye(N, device=device).unsqueeze(0).expand(B, -1, -1)
        diag_A = torch.diagonal(A, dim1=-2, dim2=-1)
        D_inv = torch.diag_embed(1.0 / (diag_A + 1e-6))
        A_T = A.transpose(1, 2)
        
        ops = [I, A, D_inv, A_T]
        return torch.stack(ops, dim=1)

# ==========================================
# 2. 可学习求解器 (不变)
# ==========================================
class LearnableSolver(nn.Module):
    def __init__(self, n_ops, n_iter=10, n_stages=1):
        super().__init__()
        self.n_iter = n_iter
        self.n_stages = n_stages
        self.n_ops = n_ops
        self.w_phi = nn.Parameter(torch.randn(n_iter, n_stages, n_ops) * 1e-3)
        self.w_psi = nn.Parameter(torch.randn(n_iter, n_stages, n_ops) * 1e-3)

    def construct_matrix(self, weights, ops):
        B, _, N, _ = ops.shape
        Stages = weights.shape[0]
        current_matrix = torch.eye(N, device=ops.device).unsqueeze(0).expand(B, -1, -1)
        
        for j in range(Stages):
            w = weights[j]
            stage_op = torch.einsum('k, bknm -> bnm', w, ops)
            current_matrix = torch.bmm(current_matrix, stage_op)
            
        return current_matrix

    def forward(self, A, b):
        B, N, _ = A.shape
        x_k = torch.zeros(B, N, 1, device=A.device)
        x_km1 = x_k.clone()
        
        op_pool = OperatorPool()
        ops = op_pool.get_operators(A)
        
        trajectory = []
        
        for k in range(self.n_iter):
            Phi = self.construct_matrix(self.w_phi[k], ops)
            Psi = self.construct_matrix(self.w_psi[k], ops)
            
            Ax = torch.bmm(A, x_k)
            r_k = b - Ax
            
            momentum = torch.bmm(Psi, x_k - x_km1)
            correction = torch.bmm(Phi, r_k)
            
            x_next = x_k + correction + momentum
            x_next = torch.clamp(x_next, -1e4, 1e4)
            
            x_km1 = x_k
            x_k = x_next
            trajectory.append(x_k)
            
        return trajectory
        
    def print_formula(self, op_names=None, threshold=1e-3):
        if op_names is None:
            full_ops = ["I", "A", "D^{-1}", "A^T", "A^{-1}"]
            op_names = full_ops[:self.n_ops]

        w_phi_np = self.w_phi.detach().cpu().numpy()
        w_psi_np = self.w_psi.detach().cpu().numpy()
        T, n_stages, _ = w_phi_np.shape
        
        print("\n" + "="*60)
        print(f"📋 学习到的策略 (Sparse View)")
        print("-" * 60)

        def format_linear_comb(weights):
            terms = []
            for idx, w in enumerate(weights):
                if abs(w) > threshold:
                    sign = "+" if w >= 0 else "-"
                    terms.append(f"{sign} {abs(w):.4f}*{op_names[idx]}")
            return " ".join(terms) if terms else "0"

        for k in range(T):
            phi_str = " @ ".join([format_linear_comb(w_phi_np[k, s]) for s in range(n_stages)])
            psi_str = " @ ".join([format_linear_comb(w_psi_np[k, s]) for s in range(n_stages)])
            print(f"k={k+1}: Φ={phi_str} | Ψ={psi_str}")
        print("="*60 + "\n")

# ==========================================
# 3. 数据集生成 (核心修改：返回 TensorDataset)
# ==========================================
def create_dataset(num_samples, N, device):
    """
    一次性生成大量数据，封装为 TensorDataset
    """
    print(f"Generating {num_samples} samples on {device}...")
    
    # 1. 批量生成原始数据
    M = torch.randn(num_samples, N, N, device=device)
    A = torch.bmm(M.transpose(1, 2), M) + 0.1 * torch.eye(N, device=device).unsqueeze(0)
    x_gt = torch.randn(num_samples, N, 1, device=device)
    b = torch.bmm(A, x_gt)
    
    # 2. 归一化处理
    scaling_factor = torch.max(torch.sum(torch.abs(A), dim=2), dim=1, keepdim=True).values.unsqueeze(2)
    A_norm = A / scaling_factor
    b_norm = b / scaling_factor
    
    # 3. 封装
    return TensorDataset(A_norm, b_norm, x_gt)

# ==========================================
# 4. 评估函数
# ==========================================
def evaluate(model, dataloader, device, desc="Validation"):
    model.eval()
    total_rel_error = 0.0
    count = 0
    
    with torch.no_grad():
        for A, b, x_gt in dataloader:
            # 这里的 A, b, x_gt 已经在 device 上了，因为 dataset 就在 device 上
            # 如果 dataset 在 CPU，这里需要 .to(device)
            trajectory = model(A, b)
            x_final = trajectory[-1]
            
            diff = torch.norm(x_final - x_gt, dim=(1,2))
            gt_norm = torch.norm(x_gt, dim=(1,2))
            # 累加 Batch 的总误差和
            total_rel_error += (diff / (gt_norm + 1e-6)).sum().item()
            count += A.shape[0]
            
    model.train()
    return total_rel_error / count

def baseline_compare(test_loader, device, n_iter=10, method="CG"):
    print("\n" + "="*60)
    print("⚖️  BASELINE COMPARISON")
    print("="*60)
    err = evaluate_baseline_solver(test_loader, device, iters=n_iter, method=method)
    return err
# ==========================================
# 5. 训练主流程 (基于 DataLoader)
# ==========================================
def train():
    DEVICE = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    # A is [M,N] ; x is [N,1], b is [M,1]
    M = 50
    N = 10
    BATCH_SIZE = 51200
    N_ITER = 5
    EPOCHS = 50000  # 总共训练多少轮
    SPARSITY_LAMBDA = 3e-4 # 稀疏性惩罚
    N_STAGES = 1
    
    # 1. 准备数据 (Train: 20000, Val: 2000, Test: 2000)
    train_ds = create_dataset(200000, N, DEVICE)
    val_ds = create_dataset(2000, N, DEVICE)
    test_ds = create_dataset(20, N, DEVICE)
    
    # 2. 创建 DataLoader
    # shuffle=True 保证每个 Epoch 数据的顺序不同
    train_loader = DataLoader(train_ds, batch_size=BATCH_SIZE, shuffle=True)
    val_loader = DataLoader(val_ds, batch_size=BATCH_SIZE, shuffle=False)
    test_loader = DataLoader(test_ds, batch_size=BATCH_SIZE, shuffle=False)
    
    model = LearnableSolver(n_ops=4, n_iter=N_ITER, n_stages=N_STAGES).to(DEVICE)
    optimizer = optim.Adam(model.parameters(), lr=0.005)
    
    SGD_err = baseline_compare(test_loader, DEVICE, n_iter=N_ITER, method="CG")
    print(f"🔹 CG Method          | Rel Error: {SGD_err:.6f}\n")
    
    print(f"\nStart Training: {EPOCHS} Epochs, {len(train_ds)} Training Samples.\n")
    
    for epoch in range(EPOCHS):
        total_epoch_loss = 0.0
        num_batches = 0
        
        # --- Inner Loop: Iterate over Batches ---
        for batch_idx, (A, b, x_gt) in enumerate(train_loader):
            optimizer.zero_grad()
            
            # Forward
            trajectory = model(A, b)
            
            # MSE Loss
            mse_loss = 0.0
            valid_steps = 0
            for k, x_k in enumerate(trajectory):
                step_loss = F.mse_loss(x_k, x_gt)
                if torch.isfinite(step_loss):
                    w = 0.8 ** (N_ITER - 1 - k)
                    mse_loss += w * step_loss
                    valid_steps += 1
            
            if valid_steps == 0: continue

            # Sparsity Loss
            l1_loss = torch.sum(torch.abs(model.w_phi)) + torch.sum(torch.abs(model.w_psi))
            loss = mse_loss + SPARSITY_LAMBDA * l1_loss
            
            # Backward
            if torch.isnan(loss) or torch.isinf(loss): continue
            
            loss.backward()
            torch.nn.utils.clip_grad_norm_(model.parameters(), max_norm=1.0)
            optimizer.step()
            
            total_epoch_loss += loss.item()
            num_batches += 1
        
        # --- End of Epoch Evaluation ---
        avg_loss = total_epoch_loss / max(num_batches, 1)
        val_error = evaluate(model, val_loader, DEVICE)
        
        print(f"Epoch {epoch+1:3d}/{EPOCHS} | Avg Loss: {avg_loss:.6f} | Val RelError: {val_error:.6f}")
        with open("log\\train_log.txt", "a") as f:
            f.write(f"{epoch+1}, {avg_loss:.6f}, {val_error:.6f}\n")
        # 每 10 个 Epoch 打印一次公式
        if (epoch + 1) % 10 == 0:
            model.print_formula()

    # --- Final Test ---
    print("\n" + "="*40)
    print("Training Finished. Running Test Set...")
    test_error = evaluate(model, test_loader, DEVICE, desc="Test")
    print(f"Final Test Relative Error: {test_error:.6f}")
    print("="*40)
    
    

if __name__ == "__main__":
    train()