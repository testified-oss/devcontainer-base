# [Choice] Python version: 3.9, 3.10, 3.11
FROM python:3.11-slim

# Install system dependencies and development tools with caching
RUN apt-get update && apt-get install -y --no-install-recommends \
    htop \
    tree \
    ripgrep \
    fzf \
    fd-find \
    bat \
    eza \
    python3-pip \
    nodejs \
    npm \
    && rm -rf /var/lib/apt/lists/*

# Install Language Server Protocol (LSP) support
RUN pip install --no-cache-dir \
    python-lsp-server \
    black \
    pylint \
    pytest \
    pytest-cov \
    && pip cache purge

# Install Node.js language server with version pinning
RUN npm install -g \
    typescript@latest \
    npm@latest \
    && npm cache clean --force

# Install additional dev tools for better performance
RUN pip install --no-cache-dir \
    mypy \
    flake8 \
    autopep8

# Clean up to reduce image size
RUN apt-get clean \
    && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* \
    && find /usr/share/doc -type f -delete 2>/dev/null || true

# Set default working directory
WORKDIR /workspace
