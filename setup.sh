#!/bin/bash

set -e

ARCH=x86_64

./bootstrap.sh
git clone https://github.com/neovim/neovim && \\
	cd neovim && \\
	git checkout stable
make CMAKE_BUILD_TYPE=RelWithDebInfo
cd build && cpack -G DEB && sudo dpkg -i nvim-linux-$ARCH.deb

sudo snap install nvim --classic # apt is out of date
echo -e '\n# Added by NP_dev/setup.sh\nif [ -d "/snap/bin" ]; then\n\texport PATH="/snap/bin:$PATH"\nfi' >> ~/.profile # add nvim to PATH
cargo install tree-sitter-cli
git clone https://github.com/folke/lazy.nvim ~/.local/share/nvim/lazy/lazy.nvim

