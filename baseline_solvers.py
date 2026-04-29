import torch

def sgd_linear_solver_explicit(A, x, b, lr=0.01, iterations=1000):
    """
    使用显式梯度计算的 SGD 求解线性方程组 Ax = b。
    不需要 autograd，计算速度更快。
    """
    m, n = A.shape
    loss_history = []
    
    # 确保 x 不需要梯度记录，因为我们要手动更新
    # 如果传入的 x 有 requires_grad=True，我们在 torch.no_grad() 下操作即可
    
    for k in range(iterations):
        # 1. 随机选择索引
        idx = torch.randint(0, m, (1,)).item()
        
        # 获取第 idx 行数据
        # a_i shape: (n,)
        a_i = A[idx] 
        # b_i shape: scalar
        b_i = b[idx]
        
        # 2. 显式计算误差 (Scalar)
        # 注意维度匹配：a_i 是 (n,), x 是 (n, 1)。
        # 使用 torch.dot 需要两个 1D 向量，或者使用 matmul
        
        # 预测值 prediction = a_i * x
        prediction = torch.dot(a_i, x.view(-1)) 
        
        # 误差 error = prediction - b_i
        error = prediction - b_i
        
        # 3. 显式计算梯度 (Gradient)
        # gradient = error * a_i
        # error 是标量，a_i 是向量。结果需要 reshape 成 (n, 1) 以匹配 x
        gradient = error * a_i.view(-1, 1)
        
        # 4. 更新参数
        x -= lr * gradient
            
        # 记录 Loss (仅用于观察，不参与计算)
        loss = 0.5 * error ** 2
        loss_history.append(loss.item())

    return x, loss_history
    
def sgd_kaczmarz_solver(A, x, b, iterations=1000):
    """
    使用 Kaczmarz 策略 (动态标准步长) 的 SGD 求解器。
    """
    m, n = A.shape
    loss_history = []
    
    # 为了数值稳定性，防止分母为0
    epsilon = 1e-8
    
    for k in range(iterations):
        # 1. 随机选择
        idx = torch.randint(0, m, (1,)).item()
        a_i = A[idx] 
        b_i = b[idx]
        
        # 2. 计算预测值和误差
        prediction = torch.dot(a_i, x.view(-1))
        error = prediction - b_i
        
        # 3. 计算梯度 (显式)
        # gradient = error * a_i
        
        # 4. === 关键点：计算标准动态步长 ===
        # lr = 1 / ||a_i||^2
        a_i_norm_sq = torch.dot(a_i, a_i)
        lr = 1.0 / (a_i_norm_sq + epsilon)
        
        # 5. 更新参数
        # update = lr * gradient = (1/||a_i||^2) * error * a_i
        # 这里的逻辑是：x_new = x_old - error * a_i / ||a_i||^2
        update_step = (error * lr) * a_i.view(-1, 1)
        x -= update_step
            
        # 记录 Loss
        loss = 0.5 * error ** 2
        loss_history.append(loss.item())

    return x, loss_history
    
    
# def sgd_kaczmarz_solver_batched(A, x, b, iterations=100):
#     """
#     支持 Batch 操作的 Kaczmarz SGD 求解器。
#     A: (Batch, m, n)
#     x: (Batch, n, 1)
#     b: (Batch, m, 1)
#     """
#     batch_size, m, n = A.shape
#     loss_history = []
#     epsilon = 1e-8
    
#     for k in range(iterations):
#         # 1. 随机选择一个方程索引 (所有 Batch 共享同一个行索引，以利用并行计算)
#         idx = torch.randint(0, m, (1,)).item()
        
#         # 2. 取出当前行的数据
#         # a_i shape: (Batch, 1, n) -> 保持 3D 方便 bmm
#         a_i = A[:, idx, :].unsqueeze(1) 
#         # b_i shape: (Batch, 1, 1)
#         b_i = b[:, idx, :].unsqueeze(1)
        
#         # 3. 计算预测值 (Batch Matrix Multiplication)
#         # (B, 1, n) @ (B, n, 1) -> (B, 1, 1)
#         prediction = torch.bmm(a_i, x)
        
#         # 4. 计算误差
#         error = prediction - b_i
        
#         # 5. 计算动态步长 (Kaczmarz)
#         # ||a_i||^2: (B, 1, n) @ (B, n, 1) -> (B, 1, 1)
#         # 注意：这里需要转置 a_i 来计算点积
#         a_i_transpose = a_i.transpose(1, 2)
#         norm_sq = torch.bmm(a_i, a_i_transpose) 
#         lr = 1.0 / (norm_sq + epsilon)
        
#         # 6. 更新 x
#         # update = lr * error * a_i^T
#         # scalar_part: (B, 1, 1)
#         scalar_part = lr * error 
        
#         # (B, 1, 1) * (B, 1, n) -> (B, 1, n) -> 转置回 (B, n, 1) 以匹配 x
#         update_step = (scalar_part * a_i).transpose(1, 2)
        
#         x -= update_step
        
#     return x, loss_history

def mmse_solver(A,  b):
    A_inv = torch.linalg.inv(A)
    x_final = torch.mm(A_inv, b)
    return x_final
    
    
def batch_mmse_solver_optimized(A, b):
    """
    更优化的 Batch 求解 (直接解线性方程组，避免显式求逆)
    求解 Ax = b
    """
    # 自动处理 Batch，相当于数学上的 A^{-1} * b
    return torch.linalg.solve(A, b)
    
def sgd_kaczmarz_solver_batched(A, x, b, iterations=None, epochs=1):
    """
    稳健的 Batch 版 Kaczmarz 求解器。
    
    参数:
        A: (Batch, m, n)
        x: (Batch, n, 1) - 初始猜测
        b: (Batch, m, 1) 或 (Batch, m)
        iterations: (可选) 强制指定迭代总次数（覆盖 epochs设置）
        epochs: (默认1) 遍历所有 m 个方程的轮数。建议至少 1-5 轮。
    """
    batch_size, m, n = A.shape
    
    # 1. 统一处理 b 的维度，确保它是 (Batch, m, 1)
    if b.dim() == 2: # (Batch, m)
        b = b.unsqueeze(-1)
    
    # 2. 确定迭代策略
    # 如果指定了 iterations，就跑 iterations 次
    # 如果没指定，就根据 epochs 跑 epochs * m 次
    if iterations is None:
        total_steps = m * epochs
    else:
        total_steps = iterations

    # 3. 生成访问顺序
    # 为了保证收敛，最好是“随机洗牌后循环访问”，而不是“纯随机访问”
    # 我们生成一个足够长的索引序列
    indices = []
    while len(indices) < total_steps:
        # 生成 0 到 m-1 的随机排列
        perm = torch.randperm(m, device=A.device)
        indices.append(perm)
    
    # 拼接并截取需要的长度
    indices = torch.cat(indices)[:total_steps]
    
    epsilon = 1e-8
    
    for step in range(total_steps):
        # 获取当前要处理的方程行索引 (所有Batch共用同一个行索引，利用并行优势)
        idx = indices[step]
        
        # --- 取出数据 ---
        # A[:, idx, :] shape: (Batch, n) -> unsqueeze -> (Batch, 1, n)
        a_i = A[:, idx, :].unsqueeze(1)
        
        # b[:, idx, :] shape: (Batch, 1) -> unsqueeze -> (Batch, 1, 1)
        b_i = b[:, idx, :].unsqueeze(1)
        
        # --- 前向计算 ---
        # prediction: (Batch, 1, n) @ (Batch, n, 1) -> (Batch, 1, 1)
        prediction = torch.bmm(a_i, x)
        
        # --- 误差计算 ---
        error = prediction - b_i
        
        # --- 计算动态步长 (Kaczmarz) ---
        # 模长平方 ||a_i||^2
        # (Batch, 1, n) @ (Batch, n, 1) -> (Batch, 1, 1)
        a_i_T = a_i.transpose(1, 2)
        norm_sq = torch.bmm(a_i, a_i_T)
        
        # 防止除零 (虽然 randn 很难遇到 0，但为了稳健)
        lr = 1.0 / (norm_sq + epsilon)
        
        # --- 更新 x ---
        # Update rule: x_new = x - (error / ||a||^2) * a^T
        # scalar_factor: (Batch, 1, 1)
        scalar_factor = error * lr 
        
        # update_vector: (Batch, 1, 1) * (Batch, 1, n) -> (Batch, 1, n)
        # 然后转置为 (Batch, n, 1) 以匹配 x
        update_vector = (scalar_factor * a_i).transpose(1, 2)
        
        x -= update_vector
        
    return x, None
    
    
# def evaluate_baseline_solver(dataloader, device, iters=10):
#     total_rel_error = 0.0
#     count = 0
    
#     # 确保不需要计算梯度，节省显存
#     with torch.no_grad():
#         for A, b, x_gt in dataloader:
#             # 1. 确保数据在正确的设备上
#             A = A.to(device)
#             b = b.to(device)
#             x_gt = x_gt.to(device)
            
#             # 2. 获取维度信息
#             # A shape: (Batch_Size, m, n)
#             batch_size = A.shape[0]
#             n_dim = A.shape[2] # 变量个数 (列数)
            
#             # 3. 正确初始化 x
#             # shape 必须是 (Batch_Size, n, 1)
#             x = torch.zeros(batch_size, n_dim, 1, device=device)
            
#             # 4. 调用支持 Batch 的求解器 (见下方代码)
#             x_final, _ = sgd_kaczmarz_solver_batched(A, x, b, iterations=iters)
            
#             # 5. 计算误差
#             # x_final 和 x_gt 都是 (B, n, 1)
#             diff = torch.norm(x_final - x_gt, dim=(1,2))
#             gt_norm = torch.norm(x_gt, dim=(1,2))
            
#             total_rel_error += (diff / (gt_norm + 1e-6)).sum().item()
#             count += batch_size
            
#     return total_rel_error / count

def cg_solver(A, b, x_init=None, max_iters=None, tol=1e-6):
    """
    使用共轭梯度法求解线性方程组 (针对最小二乘问题 A^T A x = A^T b)
    适用于任意矩阵 A (m x n)。
    
    参数:
        A: 系数矩阵 (m, n)
        b: 目标向量 (m, 1)
        x_init: 初始解 (n, 1)，默认为全0
        max_iters: 最大迭代次数，默认为 n * 2
        tol: 收敛阈值
        
    返回:
        x: 求解结果 (n, 1)
        loss_history: 每次迭代的残差范数记录
    """
    m, n = A.shape
    device = A.device
    
    # 如果没有指定最大迭代次数，默认设为 2n (CG理论上在n步内收敛，但考虑浮点误差通常多设一点)
    if max_iters is None:
        max_iters = n * 2
        
    # 初始化 x
    if x_init is None:
        x = torch.zeros(n, 1, device=device)
    else:
        x = x_init.clone()
        
    # CGLS 初始化
    # 原始残差 r = b - Ax
    r = b - torch.mm(A, x)
    
    # 转换到正规方程的梯度方向: p = A^T * r
    p = torch.mm(A.t(), r)
    
    # s = p (搜索方向)
    s = p.clone()
    
    # 计算初始的梯度范数平方 gamma = ||p||^2
    gamma_old = torch.sum(p * p) # dot product
    
    loss_history = []
    
    for k in range(max_iters):
        # 1. 计算步长 alpha
        # q = A * s
        q = torch.mm(A, s)
        
        # alpha = gamma_old / ||q||^2
        denom = torch.sum(q * q)
        
        # 防止除零
        if denom < 1e-12:
            break
            
        alpha = gamma_old / denom
        
        # 2. 更新 x
        x = x + alpha * s
        
        # 3. 更新残差 r
        r = r - alpha * q
        
        # 4. 更新梯度 p = A^T * r
        p = torch.mm(A.t(), r)
        
        # 5. 计算新的 gamma
        gamma_new = torch.sum(p * p)
        
        # 记录误差 (这里记录的是正规方程梯度的范数，也可以记录 r 的范数)
        current_error = torch.sqrt(gamma_new).item()
        loss_history.append(current_error)
        
        # 检查收敛
        if current_error < tol:
            # print(f"CG converged at iteration {k}")
            break
            
        # 6. 计算 beta
        beta = gamma_new / gamma_old
        
        # 7. 更新搜索方向 s
        s = p + beta * s
        
        # 更新 gamma_old
        gamma_old = gamma_new
        
    return x, loss_history
    
# import torch


# import torch

def batch_cg_solver(A, b, x_init=None, max_iters=None, tol=1e-6):
    """
    Batch 版标准共轭梯度法 (Standard CG) 求解 Ax = b
    **前提**: 矩阵 A 必须是对称正定矩阵 (SPD)。
    
    参数:
        A: SPD 系数矩阵 (Batch_Size, n, n)
        b: 目标向量 (Batch_Size, n, 1)
        x_init: 初始解 (Batch_Size, n, 1)，默认为全0
        max_iters: 最大迭代次数，默认为 n
        tol: 收敛阈值 (基于 Batch 中最大的残差范数)
        
    返回:
        x: 求解结果 (Batch_Size, n, 1)
        loss_history: 每次迭代的平均残差范数记录 (List of floats)
    """
    B, n, _ = A.shape
    device = A.device
    
    if max_iters is None:
        max_iters = n
        
    # 1. 初始化 x
    if x_init is None:
        x = torch.zeros(B, n, 1, device=device)
    else:
        x = x_init.clone()
        
    # 2. 初始化残差 r = b - Ax
    # 使用 bmm 进行 Batch 矩阵向量乘法
    # A: (B, n, n), x: (B, n, 1) -> Ax: (B, n, 1)
    Ax = torch.bmm(A, x)
    r = b - Ax
    
    # 3. 初始化搜索方向 p = r
    p = r.clone()
    
    # 计算初始残差平方和 rs_old = r^T * r
    # sum(dim=1) 后变成 (B, 1, 1)，保持维度以便后续广播
    rs_old = torch.sum(r * r, dim=1, keepdim=True)
    
    loss_history = []
    
    # 记录初始误差 (取 Batch 平均或最大，这里记录平均以便观察趋势)
    initial_error = torch.mean(torch.sqrt(rs_old)).item()
    loss_history.append(initial_error)
    
    # 检查是否所有样本初始即收敛
    if torch.max(torch.sqrt(rs_old)) < tol:
        return x, loss_history

    for k in range(max_iters):
        # 4. 矩阵-向量乘法 Ap = A * p
        # (B, n, n) * (B, n, 1) -> (B, n, 1)
        Ap = torch.bmm(A, p)
        
        # 5. 计算步长 alpha
        # curvature = p^T * A * p = p^T * Ap
        # (B, n, 1) * (B, n, 1) -> sum -> (B, 1, 1)
        curvature = torch.sum(p * Ap, dim=1, keepdim=True)
        
        # 防止除零：添加 epsilon
        # 注意：在 Batch 模式下，即使某些样本收敛了，分母也不能为0
        alpha = rs_old / (curvature + 1e-12)
        
        # 6. 更新解 x
        # alpha (B, 1, 1) 广播到 p (B, n, 1)
        x = x + alpha * p
        
        # 7. 更新残差 r
        r = r - alpha * Ap
        
        # 8. 检查收敛性
        rs_new = torch.sum(r * r, dim=1, keepdim=True)
        
        # 记录当前平均误差
        current_max_error = torch.max(torch.sqrt(rs_new)).item()
        loss_history.append(torch.mean(torch.sqrt(rs_new)).item())
        
        # 如果 Batch 中最差的样本也满足了 tol，则退出
        if current_max_error < tol:
            break
            
        # 9. 更新搜索方向 p
        # beta = rs_new / rs_old
        beta = rs_new / (rs_old + 1e-12)
        
        p = r + beta * p
        
        # 更新 rs_old
        rs_old = rs_new
        
    return x, loss_history

def standard_cg_solver(A, b, x_init=None, max_iters=None, tol=1e-6):
    """
    标准共轭梯度法 (Standard CG) 求解 Ax = b
    **前提**: 矩阵 A 必须是对称正定矩阵 (SPD)。
    
    参数:
        A: SPD 系数矩阵 (n, n)
        b: 目标向量 (n, 1)
        x_init: 初始解 (n, 1)，默认为全0
        max_iters: 最大迭代次数，默认为 n
        tol: 收敛阈值 (基于残差范数)
        
    返回:
        x: 求解结果 (n, 1)
        loss_history: 每次迭代的残差范数记录
    """
    n = A.shape[0]
    device = A.device
    
    # 默认最大迭代次数设为 n (CG 理论上在 n 步内收敛)
    if max_iters is None:
        max_iters = n
        
    # 1. 初始化 x
    if x_init is None:
        x = torch.zeros(n, 1, device=device)
    else:
        x = x_init.clone()
        
    # 2. 初始化残差 r = b - Ax
    # 注意：这里不需要像 CGLS 那样计算 A.t() @ r
    r = b - torch.mm(A, x)
    
    # 3. 初始化搜索方向 p = r
    p = r.clone()
    
    # 计算初始残差平方和 rs_old = r^T * r
    rs_old = torch.sum(r * r)
    
    loss_history = []
    initial_error = torch.sqrt(rs_old).item()
    loss_history.append(initial_error)
    
    # 如果初始残差已经很小，直接返回
    if initial_error < tol:
        return x, loss_history

    for k in range(max_iters):
        # 4. 矩阵-向量乘法 (这是计算量最大的一步，仅需一次)
        # Ap = A * p
        Ap = torch.mm(A, p)
        
        # 5. 计算步长 alpha
        # curvature = p^T * A * p
        curvature = torch.sum(p * Ap)
        
        # 防止除零 (虽然理论上 SPD 矩阵 curvature > 0)
        if curvature < 1e-12:
            break
            
        alpha = rs_old / curvature
        
        # 6. 更新解 x
        # x = x + alpha * p
        x.add_(alpha * p)
        
        # 7. 更新残差 r
        # r = r - alpha * Ap
        r.add_(Ap, alpha=-alpha)
        
        # 8. 检查收敛性
        rs_new = torch.sum(r * r)
        current_error = torch.sqrt(rs_new).item()
        loss_history.append(current_error)
        
        if current_error < tol:
            break
            
        # 9. 更新搜索方向 p
        # beta = (r_{k+1}^T * r_{k+1}) / (r_k^T * r_k)
        beta = rs_new / rs_old
        
        # p = r + beta * p
        p = r + beta * p
        
        # 更新 rs_old
        rs_old = rs_new
        
    return x, loss_history
    
import torch

def batch_NSA_solver(A, b, steps=20):
    """
    使用纽曼级数展开求解 Ax = b，不进行显式求逆。
    
    参数:
        A: Tensor, shape [B, N, N], 一组SPD矩阵
        b: Tensor, shape [B, N, 1] 或 [B, N], 目标向量
        steps: int, 级数展开的项数 (迭代次数)
        
    返回:
        x: Tensor, shape 与 b 相同, 方程的近似解
    """
    if b.dim() == 2:
        b = b.unsqueeze(-1) # 调整为 [B, N, 1] 以进行矩阵乘法
    
    B, N, _ = A.shape
    device = A.device
    
    # 1. 计算缩放因子 alpha 以确保收敛
    # 对于 SPD 矩阵，我们需要 alpha * A 的特征值位于 (0, 2) 之间，
    # 使得 (I - alpha * A) 的特征值位于 (-1, 1) 之间。
    # 这里使用无穷范数（最大行绝对值之和）作为最大特征值的上界估计。
    # alpha = 1 / (||A||_inf * 1.02) ，乘 1.02 是为了数值稳定性
    norm_inf = torch.sum(torch.abs(A), dim=2, keepdim=True) # [B, N, 1]
    max_row_sum, _ = torch.max(norm_inf, dim=1, keepdim=True) # [B, 1, 1]
    alpha = 1.0 / (max_row_sum * 1.02) 
    
    # 2. 准备迭代项 T = I - alpha * A
    I = torch.eye(N, device=device).expand(B, N, N)
    T = I - alpha * A  # [B, N, N]
    
    # 3. 初始化
    # 我们要计算: x = alpha * (I + T + T^2 + ... + T^k) b
    # 令 v = alpha * b
    # 则 x = v + T*v + T*(T*v) + ...
    
    v = alpha * b      # [B, N, 1]
    current_term = v   # 当前累乘项
    x = v.clone()      # 结果累加器
    
    # 4. 迭代累加
    for k in range(steps):
        # 计算下一项: T * current_term
        current_term = torch.bmm(T, current_term)
        x = x + current_term
        
    return x
    
import numpy as np

def batch_chebyshev_solve(A, b, lambda_min, lambda_max, x0=None, max_iter=100, tol=1e-6):
     # 1. 维度处理：确保 b 和 x 是 (Batch, N, 1) 以便进行广播矩阵乘法
    if b.ndim == 2:
        b = b.unsqueeze(-1) # (Batch, N) -> (Batch, N, 1)
    
    batch_size = A.shape[0]
    
    if x0 is None:
        x = torch.zeros_like(b)
    else:
        x = x0.clone()
        if x.ndim == 2:
            x = x.unsqueeze(-1)

    # 2. 处理 lambda 参数 (支持每个样本有不同的特征值范围)
    # 如果输入是 Tensor (Batch,)，需要调整为 (Batch, 1, 1) 以便与 x (Batch, N, 1) 运算
    if isinstance(lambda_min, torch.Tensor) and lambda_min.ndim == 1:
        lambda_min = lambda_min.view(-1, 1, 1)
    if isinstance(lambda_max, torch.Tensor) and lambda_max.ndim == 1:
        lambda_max = lambda_max.view(-1, 1, 1)

    # 3. 预计算参数
    # gamma: 最佳 Richardson 步长
    gamma = 2.0 / (lambda_max + lambda_min)
    # mu: 收敛速率相关系数
    mu = (lambda_max - lambda_min) / (lambda_max + lambda_min)
    
    # 4. 初始化
    # r0 = b - A @ x0
    r = b - torch.bmm(A, x)
    
    # 计算初始残差范数 (用于判断收敛)
    r_norm_0 = torch.norm(r, dim=1, keepdim=True) # (Batch, 1, 1)
    # 避免除以 0
    r_norm_0 = torch.where(r_norm_0 < 1e-12, torch.ones_like(r_norm_0), r_norm_0)

    # --- 第 1 步 (k=0) ---
    # x1 = x0 + gamma * r0
    x_prev = x.clone()
    x = x + gamma * r
    
    # 初始化 omega (对应公式中的 omega_1, 但用于计算 omega_2)
    omega = 2.0
    
    # --- 主循环 (k=1, 2, ...) ---
    for k in range(1, max_iter):
        # 计算残差 r = b - A @ x
        r = b - torch.bmm(A, x)
        
        # 检查收敛性 (可选，为了性能可以每隔几次检查)
        # current_norm = torch.norm(r, dim=1, keepdim=True)
        # if torch.max(current_norm / r_norm_0) < tol:
        #     break

        # 更新 omega
        # omega_{k+1} = 4 / (4 - mu^2 * omega_k)
        omega_new = 4.0 / (4.0 - mu**2 * omega)
        
        # 更新 x (三项递推)
        # x_{k+1} = omega_{new} * (gamma * r + x_k - x_{k-1}) + x_{k-1}
        # 这里: x 是 x_k, x_prev 是 x_{k-1}
        
        term1 = gamma * r
        term2 = x - x_prev
        x_new = omega_new * (term1 + term2) + x_prev
        
        # 滚动变量
        x_prev = x
        x = x_new
        omega = omega_new

    # 返回结果，去掉最后一个维度 (Batch, N, 1) -> (Batch, N)
    return x
# --- 测试代码 ---
# if __name__ == "__main__":
#     # 1. 构造一个随机的 SPD 矩阵
#     N = 100
#     np.random.seed(42)
#     B = np.random.randn(N, N)
#     A = B.T @ B + 0.1 * np.eye(N) # 保证正定
    
#     # 计算精确特征值以用于测试 (实际应用中通常使用估计值)
#     eigvals = np.linalg.eigvalsh(A)
#     l_min = np.min(eigvals)
#     l_max = np.max(eigvals)
#     print(f"Condition Number: {l_max/l_min:.2f}")

#     # 2. 构造 Batch 数据
#     BatchSize = 5
#     x_true = np.random.randn(N, BatchSize)
#     b = A @ x_true
    
#     # 3. 求解
#     x_sol, history = chebyshev_iteration(A, b, l_min, l_max, max_iter=200, tol=1e-8)
    
#     # 4. 验证
#     error = np.linalg.norm(x_sol - x_true) / np.linalg.norm(x_true)
#     print(f"Relative Error: {error:.2e}")
#     print(f"Final Residual Norm: {history[-1]:.2e}")

# ==========================================
# 测试代码
# ==========================================
# if __name__ == "__main__":
#     torch.manual_seed(42)
    
#     # 设置参数
#     B = 3   # Batch size
#     N = 5   # Matrix size
    
#     # 生成随机的 SPD 矩阵 A
#     # A = Q * Q^T + epsilon * I
#     Q = torch.randn(B, N, N)
#     A = torch.bmm(Q, Q.transpose(1, 2)) + 1e-3 * torch.eye(N).expand(B, N, N)
    
#     # 生成随机向量 b
#     b = torch.randn(B, N, 1)
    
#     # 1. 使用纽曼级数求解
#     x_neumann = solve_neumann_series(A, b, steps=50)
    
#     # 2. 使用 PyTorch 内置求解器 (作为真值参考)
#     x_true = torch.linalg.solve(A, b)
    
#     # 3. 比较结果
#     print("Batch size:", B)
#     print("Matrix size:", N)
#     print("\n--- 结果验证 ---")
#     for i in range(B):
#         error = torch.norm(x_neumann[i] - x_true[i]) / torch.norm(x_true[i])
#         print(f"Batch {i}: 相对误差 = {error.item():.6f}")
        
#     print("\n注意：纽曼级数的收敛速度取决于矩阵的条件数。")
#     print("条件数越差，需要越多的 steps 才能达到高精度。")
    
    
# def evaluate_baseline_solver(dataloader, device, iters=10, method="CG"):
#     total_rel_error = 0.0
#     count = 0
    
#     # 确保不需要计算梯度，节省显存
#     with torch.no_grad():
#         for A, b, x_gt in dataloader:
#             # 1. 确保数据在正确的设备上
#             A = A.to(device)
#             b = b.to(device)
#             x_gt = x_gt.to(device)
            
#             # 2. 获取维度信息
#             # A shape: (Batch_Size, m, n)
#             batch_size = A.shape[0]
#             n_dim = A.shape[2] # 变量个数 (列数)
            
#             # --- 修改部分开始：遍历 Batch 逐个求解 ---
#             for i in range(batch_size):
#                 # 提取单个样本的数据
#                 # A_curr shape: (m, n)
#                 # b_curr shape: (m, 1)
#                 A_curr = A[i]
#                 b_curr = b[i]
#                 x_gt_curr = x_gt[i]
                
#                 # b_tmp = torch.mm(A_curr, x_gt_curr)
#                 # 3. 正确初始化 x (针对单个样本)
#                 # shape 必须是 (n, 1)
#                 x_curr = torch.zeros(n_dim, 1, device=device)
                
#                 # 4. 调用单样本求解器
#                 # 使用传入的 iters 参数 (例如 1000)
#                 if method == "SGD":
#                     x_final_curr, _ = sgd_kaczmarz_solver(A_curr, x_curr, b_curr, iterations=iters)
#                 elif method == "CG":
#                     x_final_curr, _ = standard_cg_solver(A_curr, b_curr, x_init=x_curr, max_iters=iters, tol=1e-6)
#                 # else:
                
#                 # 5. 计算单个样本的误差
#                 # 计算 L2 范数
#                 diff = torch.norm(x_final_curr - x_gt_curr)
#                 gt_norm = torch.norm(x_gt_curr)
                
#                 # 累加相对误差
#                 total_rel_error += (diff / (gt_norm + 1e-6)).item()
#             # --- 修改部分结束 ---
            
#             count += batch_size
            
#     return total_rel_error / count

# # ==========================================
# # 测试代码
# # ==========================================
# # if __name__ == "__main__":
# #     torch.manual_seed(42)

# #     # 数据生成
# #     m, n = 10, 10
# #     A = torch.randn(m, n)
# #     true_x = torch.randn(n, 1)
# #     b = torch.mm(A, true_x)

# #     # 初始化猜测值 (不需要 requires_grad=True)
# #     x = torch.zeros(n, 1)

# #     # 求解
# #     print("开始显式梯度计算求解...")
# #     # solved_x, _ = sgd_linear_solver_explicit(A, x, b, lr=0.1, iterations=10)
# #     solved_x, _ = sgd_kaczmarz_solver(A, x, b, iterations=100)
# #     # 验证
# #     print(f"真实解 (前3): {true_x.flatten()[:3]}")
# #     print(f"计算解 (前3): {solved_x.flatten()[:3]}")
    
# #     mse = torch.mean((torch.mm(A, solved_x) - b) ** 2)
# #     diff = torch.norm(solved_x - true_x)
# #     gt_norm = torch.norm(true_x)
# #     total_rel_error = (diff / (gt_norm + 1e-6)).item()
# #     print(f"最终误差 MSE: {mse.item():.6f}\n")
# #     print(f"最终误差 (相对): {total_rel_error:.6f}")

# if __name__ == "__main__":
#     torch.manual_seed(42)

#     # 数据生成
#     # m = n 保证是方阵，为了唯一性，我们需要保证 A 可逆
#     m, n = 10, 10
    
#     # --- 修改点 1: 构造满秩矩阵 A ---
#     # 方法：生成随机矩阵后，加上一个较大权重的单位矩阵。
#     # 这使得矩阵倾向于“对角占优”，严格保证了矩阵是可逆的（满秩），因此解唯一。
#     # 同时这也改善了条件数，利于迭代法收敛。
#     A = torch.randn(m, n) + torch.eye(m, n) * 3.0
    
#     true_x = torch.randn(n, 1)
#     b = torch.mm(A, true_x) # b 在 A 的列空间内，保证解存在

#     # 初始化猜测值
#     x = torch.zeros(n, 1)

#     # 求解
#     print("开始求解...")
#     # 注意：iters 可能需要根据 A 的条件数适当调整，良态矩阵收敛很快
#     # solved_x, _ = sgd_kaczmarz_solver(A, x, b, iterations=100)
#     solved_x, _ = cg_solver(A, b, x_init=x, max_iters=5, tol=1e-6)
#     # 验证
#     print(f"真实解 (前3): {true_x.flatten()[:3]}")
#     print(f"计算解 (前3): {solved_x.flatten()[:3]}")
    
#     # --- 修改点 2: 修正相对误差的分母 ---
#     # 原代码是 torch.norm(x)，x 是全0初始值，会导致分母几乎为0。
#     # 应该计算真实值 true_x 的范数。
#     gt_norm = torch.norm(true_x) 
    
#     diff = torch.norm(solved_x - true_x)
    
#     # 计算误差
#     mse = torch.mean((torch.mm(A, solved_x) - b) ** 2)
#     total_rel_error = (diff / (gt_norm + 1e-6)).item()
    
#     print(f"最终误差 MSE: {mse.item():.6f}")
#     print(f"最终误差 (相对): {total_rel_error:.6f}")