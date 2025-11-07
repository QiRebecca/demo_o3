# OpenEvolve 输出目录结构

## 📁 默认输出路径

```
openevolve/result/<task_name>/
```

其中 `<task_name>` 从环境变量 `ALGO_TUNE_TASK` 获取。

## 📂 完整目录结构

```
openevolve/result/aes_gcm_encryption/
├── best_program.py                      # ⭐⭐⭐ 最优代码（直接在根目录）
├── best_program_info.json               # ⭐⭐⭐ 性能指标（直接在根目录）
│
└── log/                                 # 所有日志和记录
    ├── openevolve_YYYYMMDD_HHMMSS.log   # ⭐ 运行日志
    ├── evolution_trace.jsonl            # ⭐ 演化轨迹
    │
    ├── iteration_001_*_prompt.json      # ⭐ Iteration 1 的 prompt
    ├── iteration_001_*_response.txt     # ⭐ Iteration 1 的 LLM 响应
    ├── iteration_001_*_reasoning.txt    # ⭐⭐ Iteration 1 的 O3 推理过程
    │
    ├── iteration_002_*_prompt.json
    ├── iteration_002_*_response.txt
    ├── iteration_002_*_reasoning.txt
    │
    └── ... (每个 iteration 一组文件)
```

## 📄 文件说明

### 根目录文件

#### best_program.py ⭐⭐⭐
最终的最优 Solver 代码，可以直接使用。

#### best_program_info.json ⭐⭐⭐
```json
{
  "id": "...",
  "generation": 0,
  "iteration": 0,
  "metrics": {
    "mean_speedup": 1.234,        // ⭐ 主要性能指标
    "accuracy": 1.0,
    "num_valid": 10.0,
    ...
  }
}
```

### log/ 目录文件

#### openevolve_YYYYMMDD_HHMMSS.log
详细运行日志，包含所有演化过程的信息。

#### evolution_trace.jsonl
每行一个 JSON 对象，记录每次 iteration 的完整信息：
```jsonl
{"iteration":1,"improvement":{"mean_speedup":0.05},...}
{"iteration":2,"improvement":{"mean_speedup":0.12},...}
```

#### iteration_XXX_YYYYMMDD_HHMMSS_prompt.json
发送给 LLM 的完整 prompt（包含 system 和 user 消息）。

#### iteration_XXX_YYYYMMDD_HHMMSS_response.txt
LLM 返回的完整响应。

#### iteration_XXX_YYYYMMDD_HHMMSS_reasoning.txt ⭐⭐
O3/O1 等 reasoning 模型的推理过程（如果模型支持）。

## 🎯 快速访问

```bash
# 查看最佳 speedup
jq '.metrics.mean_speedup' openevolve/result/aes_gcm_encryption/best_program_info.json

# 查看某次 iteration 的 prompt
cat openevolve/result/aes_gcm_encryption/log/iteration_001_*_prompt.json | jq '.'

# 查看 O3 推理过程
cat openevolve/result/aes_gcm_encryption/log/iteration_001_*_reasoning.txt

# 查看演化轨迹
cat openevolve/result/aes_gcm_encryption/log/evolution_trace.jsonl | jq '.'

# 查看最新日志
tail -f openevolve/result/aes_gcm_encryption/log/openevolve_*.log
```

## ⚙️ 配置

所有这些输出都已在 `openevolve/configs/algotune_prompt.yaml` 中启用：
- ✅ database.log_prompts = true
- ✅ evolution_trace.enabled = true
- ✅ evolution_trace.include_code = true
- ✅ evolution_trace.include_prompts = true

