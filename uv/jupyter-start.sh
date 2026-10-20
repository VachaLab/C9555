#!/bin/bash -l

# Make uv available
export PATH="$HOME/.local/bin:$PATH"

# Check that uv is installed
if ! command -v uv &>/dev/null; then
    echo "Error: uv is not installed or cannot be found."
    exit 1
fi

# Activate Python virtual environment
source .venv/bin/activate

# Start Jupyter Lab
uv run --with jupyter jupyter lab --no-browser
