#!/bin/bash

set -e

CWD=`pwd`

ARCH=x86_64

./bootstrap.sh
. "$HOME/.bashrc"
git clone https://github.com/neovim/neovim ~/.local/share/neovim && \
	cd ~/.local/share/neovim && \
	git checkout stable
make CMAKE_BUILD_TYPE=RelWithDebInfo
cd build && cpack -G DEB && sudo dpkg -i nvim-linux-$ARCH.deb # uninstall with sudo dpkg -r neovim

cd $CWD
make
cargo install tree-sitter-cli
git clone https://github.com/folke/lazy.nvim ~/.local/share/nvim/lazy/lazy.nvim
sudo apt-get install -y -qq libatomic1

# install LSPs
uv tool install pyright
uv tool install ruff

