#!/bin/bash
# O3 Testing Demo Script
# Exact 1:1 copy of original command, only changing:
#   1. Paths to point to demo folder
#   2. --primary-model from gpt-4o to o3

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEMO_ROOT="$SCRIPT_DIR"
PARENT_DIR="$(cd "$DEMO_ROOT/.." && pwd)"

# Change to demo directory (self-contained, no dependency on parent)
# This matches: cd /data/zq/evolve
cd "$DEMO_ROOT"

# Activate virtual environment if it exists
if [ -d "venv" ]; then
    echo "Activating virtual environment..."
    source venv/bin/activate
else
    echo "Warning: Virtual environment not found. Using system Python."
fi

# Find Python command (prefer python3, fallback to python)
if command -v python3 &> /dev/null; then
    PYTHON_CMD="python3"
elif command -v python &> /dev/null; then
    PYTHON_CMD="python"
else
    echo "Error: Python not found. Please install Python 3.10+ or activate virtual environment."
    exit 1
fi

# Set PYTHONPATH to include demo directory so Python can find openevolve module
export PYTHONPATH="$DEMO_ROOT:$PYTHONPATH"

# Exact copy of original command structure, only paths and model changed
# Using relative paths exactly like original: AlgoTune/evaluate.py and openevolve/configs/...
ALGO_TUNE_TASK=affine_transform_2d \
ALGO_TUNE_DATA_DIR="$DEMO_ROOT/AlgoTune/data" \
ALGO_TUNE_SPLIT=train \
ALGO_TUNE_NUM_RUNS=10 \
ALGO_TUNE_GENERATION_FILE="$DEMO_ROOT/reports/train_baseline.json" \
$PYTHON_CMD openevolve/openevolve-run.py \
  "$DEMO_ROOT/AlgoTune/AlgoTuneTasks/affine_transform_2d/affine_transform_2d.py" \
  AlgoTune/evaluate.py \
  --config openevolve/configs/algotune_prompt.yaml \
  --primary-model o3 \
  --iterations 20

