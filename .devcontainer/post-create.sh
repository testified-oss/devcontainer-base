#!/bin/bash
set -e

# Setup Python environment
python3 -m pip install --upgrade pip
python3 -m pip install black pylint pytest

# Setup Node.js environment
npm install -g eslint

# Create project structure if needed
mkdir -p src tests docs

echo "Development environment setup complete!"
echo "Neovim is configured with Python and JavaScript support"
