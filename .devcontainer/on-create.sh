#!/bin/bash
set -e

# Update and upgrade system packages
echo "Updating system packages..."
sudo apt-get update && \
    sudo apt upgrade -y && \
    sudo apt-get install -y dos2unix libsecret-1-0 xdg-utils && \
    sudo apt clean -y && \
    sudo rm -rf /var/lib/apt/lists/*

# Configure git for better collaboration
git config --global pull.rebase false
git config --global init.defaultBranch main
git config --global core.autocrlf input

# Install Neovim configuration with improved plugins
echo "Installing Neovim configuration..."
mkdir -p ~/.config/nvim
cat > ~/.config/nvim/init.vim << 'VIMRC'
" Neovim basic configuration
syntax enable
filetype plugin indent on
set number
set relativenumber
set expandtab
set shiftwidth=2
set tabstop=2
set smartindent
set autoindent
set smartcase
set ignorecase
set hlsearch
set incsearch
set wrap
set clipboard=unnamedplus
set mouse=a
set wildmenu
set ignorecase smartcase
VIMRC

# Install additional Neovim plugins if lazy.nvim is available
if [ -d ~/.local/share/nvim/lazy ]; then
    echo "Neovim plugins already configured"
fi

echo "Development environment setup complete!"
