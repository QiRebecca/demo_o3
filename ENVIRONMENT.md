# 环境设置说明

## Python 版本要求

- Python >= 3.10

## 安装依赖

### 方法 1: 使用 pip

```bash
cd /data/zq/evolve/demo_o3_test
pip install -r requirements.txt
```

### 方法 2: 使用 conda（推荐）

```bash
# 创建新的 conda 环境
conda create -n demo_o3_test python=3.10 -y
conda activate demo_o3_test

# 安装依赖
cd /data/zq/evolve/demo_o3_test
pip install -r requirements.txt
```

### 方法 3: 使用虚拟环境

```bash
# 创建虚拟环境
cd /data/zq/evolve/demo_o3_test
python3 -m venv venv
source venv/bin/activate  # Linux/Mac
# 或
venv\Scripts\activate  # Windows

# 安装依赖
pip install -r requirements.txt
```

## 环境变量设置

运行 demo 前，需要设置以下环境变量：

```bash
export OPENAI_API_KEY=your_api_key_here
export OPENAI_API_BASE=https://api.shubiaobiao.cn/v1  # 可选，默认使用配置文件中的值
```

## 验证环境

运行以下命令验证环境是否正确设置：

```bash
python -c "import openevolve; import AlgoTuneTasks; print('Environment OK')"
```

## 注意事项

1. **CUDA/GPU 支持**: 如果使用 GPU，确保安装了对应的 CUDA 版本的 PyTorch
2. **系统依赖**: 某些包（如 `dace`, `pythran`）可能需要系统级别的编译工具
3. **内存要求**: 建议至少 8GB RAM
4. **磁盘空间**: 依赖安装可能需要数 GB 磁盘空间

## 常见问题

### 安装失败

如果某些包安装失败，可以尝试：
- 更新 pip: `pip install --upgrade pip`
- 使用 conda 安装部分依赖: `conda install numpy scipy pandas`

### CUDA 相关错误

如果遇到 CUDA 相关错误，可以安装 CPU 版本的 PyTorch：
```bash
pip install torch --index-url https://download.pytorch.org/whl/cpu
```

