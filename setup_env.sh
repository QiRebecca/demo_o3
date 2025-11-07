#!/bin/bash
# Quick environment setup script for O3 Testing Demo

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=========================================="
echo "O3 Testing Demo - Environment Setup"
echo "=========================================="
echo ""

# Step 1: Find Python 3.10+ version
echo "Step 1: Finding Python 3.10+..."
PYTHON_CMD=""
REQUIRED_VERSION="3.10"

# Try common Python version commands and paths
PYTHON_CANDIDATES=(
    "python3.12"
    "python3.11"
    "python3.10"
    "python3"
    "/Library/Frameworks/Python.framework/Versions/3.12/bin/python3.12"
    "/Library/Frameworks/Python.framework/Versions/3.11/bin/python3.11"
    "/Library/Frameworks/Python.framework/Versions/3.10/bin/python3.10"
)

for py_cmd in "${PYTHON_CANDIDATES[@]}"; do
    if command -v "$py_cmd" &> /dev/null || [ -f "$py_cmd" ]; then
        VERSION=$($py_cmd --version 2>&1 | awk '{print $2}' | cut -d. -f1,2)
        if [ "$(printf '%s\n' "$REQUIRED_VERSION" "$VERSION" | sort -V | head -n1)" = "$REQUIRED_VERSION" ]; then
            PYTHON_CMD="$py_cmd"
            echo "✓ Found Python $VERSION at: $py_cmd"
            break
        fi
    fi
done

if [ -z "$PYTHON_CMD" ]; then
    echo "❌ Error: Python >= 3.10 is required but not found."
    echo "Please install Python 3.10 or higher."
    exit 1
fi

echo ""

# Step 2: Check if requirements.txt exists
if [ ! -f "requirements.txt" ]; then
    echo "❌ Error: requirements.txt not found"
    exit 1
fi

# Step 3: Create virtual environment
echo "Step 2: Creating virtual environment 'venv'..."
if [ -d "venv" ]; then
    echo "Virtual environment 'venv' already exists."
    read -p "Do you want to recreate it? [y/N]: " recreate
    if [[ "$recreate" =~ ^[Yy]$ ]]; then
        echo "Removing existing virtual environment..."
        rm -rf venv
        echo "Creating new virtual environment..."
        $PYTHON_CMD -m venv venv
    else
        echo "Using existing virtual environment."
    fi
else
    $PYTHON_CMD -m venv venv
fi

echo ""

# Step 4: Activate virtual environment
echo "Step 3: Activating virtual environment..."
source venv/bin/activate

# Verify we're in the virtual environment
if [ -z "$VIRTUAL_ENV" ]; then
    echo "❌ Error: Failed to activate virtual environment"
    exit 1
fi
echo "✓ Virtual environment activated: $VIRTUAL_ENV"
echo ""

# Step 5: Install requirements
echo "Step 4: Installing dependencies..."
pip install --upgrade pip
pip install -r requirements.txt

echo ""
echo "=========================================="
echo "Environment setup complete!"
echo "=========================================="
echo ""
echo "Virtual environment is now active."
echo "To activate it later, run: source venv/bin/activate"
echo ""
echo "Next steps:"
echo "1. Set environment variables:"
echo "   export OPENAI_API_KEY=your_api_key_here"
echo ""
echo "2. Run the demo:"
echo "   bash run_o3_test.sh"
echo ""

