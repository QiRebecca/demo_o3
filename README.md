
## 环境设置

### 安装依赖

运行 demo 前需要安装 Python 依赖。Python 版本要求 >= 3.10。

**快速安装（推荐）**：
```bash
bash setup_env.sh
```

**手动安装**：
```bash
pip install -r requirements.txt
```

**使用 venv（推荐，如果系统没有 conda）**：
```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

**使用 conda**（需要先安装 conda）：
```bash
conda create -n demo_o3_test python=3.10 -y
conda activate demo_o3_test
pip install -r requirements.txt
```

详细的环境设置说明请参考 [ENVIRONMENT.md](ENVIRONMENT.md)。

## 使用方法

### 1. 设置环境变量

确保设置了 `OPENAI_API_KEY` 和 `OPENAI_API_BASE`（如果需要）：

```bash
export OPENAI_API_KEY=your_api_key_here
export OPENAI_API_BASE=https://api.shubiaobiao.cn/v1  # 可选，默认使用配置文件中的值
```

### 2. 运行测试

从项目目录内运行：

```bash
bash run_o3_test.sh
```

脚本会自动检测项目文件夹的位置，使用项目内的所有文件。

## 检查 Reasoning 输出

运行后，检查以下位置：

1. **使用检查脚本**（推荐）：
   ```bash
   bash check_reasoning.sh
   ```

2. **手动检查 Reasoning 文件**（如果 O3 正确返回）：
   ```bash
   ls results/affine_transform_2d/log/iteration_*_reasoning.txt
   ```

3. **Prompt 和 Response 文件**：
   ```bash
   ls results/affine_transform_2d/log/iteration_*_prompt.json
   ls results/affine_transform_2d/log/iteration_*_response.txt
   ```

4. **日志文件**：
   ```bash
   tail -f results/affine_transform_2d/log/openevolve_*.log
   ```

## 配置说明

- **o3_test_config.yaml**: 使用 `o3` 作为主模型，`gpt-4o` 作为评估器模型
- **diff_based_evolution: false**: 使用完整代码重写（更适合 O3）
- **log_prompts: true**: 保存所有 prompt 和 response
- **include_prompts: true**: 在 evolution_trace 中包含 prompts（包括 reasoning）

## 预期行为

如果 O3 正确工作：
- 每个 iteration 会在 `log/` 目录下生成 `*_reasoning.txt` 文件
- 日志中会显示 "Saved O3 reasoning to: ..."
- `reasoning_content` 字段会包含模型的推理过程

如果 O3 没有返回 reasoning：
- 不会生成 `*_reasoning.txt` 文件
- 日志中可能显示 "Could not save reasoning"
- 响应对象中没有 `reasoning_content` 字段

## 故障排查

1. **检查 API 连接**：
   ```bash
   python -c "import requests; print(requests.get('https://api.shubiaobiao.cn').status_code)"
   ```

2. **检查模型名称**：
   - 尝试 `o3`, `o3-mini`, `o3-pro` 等不同名称

3. **检查日志**：
   ```bash
   grep -i "reasoning" results/affine_transform_2d/log/openevolve_*.log
   ```

4. **检查响应结构**：
   查看 `*_response.txt` 文件，确认响应格式

