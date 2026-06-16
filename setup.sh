#!/bin/bash

set -e

sudo snap install nvim --classic # apt is out of date
echo -e '\n# Added by NP_dev/setup.sh\nif [ -d "/snap/bin" ]; then\n\texport PATH="/snap/bin:$PATH"\nfi' >> ~/.profile # add nvim to PATH
cargo install tree-sitter-cli
git clone https://github.com/folke/lazy.nvim ~/.local/share/nvim/lazy/lazy.nvim

