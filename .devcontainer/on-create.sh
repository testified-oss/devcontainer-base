#!/bin/bash
set -e

## Install additional apt packages
sudo apt-get update && \
    sudo apt upgrade -y && \
    sudo apt-get install -y dos2unix libsecret-1-0 xdg-utils && \
    sudo apt clean -y && \
    sudo rm -rf /var/lib/apt/lists/*

## Configure git
git config --global pull.rebase false

## Install Neovim configuration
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
VIMRC

echo "Neovim configuration installed"
