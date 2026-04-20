# [Choice] Python version: 3.9, 3.10, 3.11
FROM python:latest

# Install system dependencies and development tools
RUN apt-get update && apt-get install -y --no-install-recommends \
    htop \
    tree \
    ripgrep \
    fzf \
    fd-find \
    bat \
    eza \
    && rm -rf /var/lib/apt/lists/*

# Install Language Server Protocol (LSP) support
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3-pip \
    nodejs \
    npm \
    && rm -rf /var/lib/apt/lists/*

# Install Python language server
RUN pip install --no-cache-dir python-lsp-server

# Install Node.js language server  
npm install -g typescript npm

# Clean up
RUN apt-get clean && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*
