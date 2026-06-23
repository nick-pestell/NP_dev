vim.opt.statuscolumn = "%{v:lnum}" -- line numbers
vim.opt.termguicolors = true -- required when using nvim inside another TUI, e.g. zellij

vim.opt.rtp:prepend("~/.local/share/nvim/lazy/lazy.nvim")
require("lazy").setup( -- plugin manager
  -- plugins
  {
    {
      "neovim/nvim-lspconfig" --lsp configuration
    },
    { 
      "ThorstenRhau/token" -- neovim theme
    },
    {
      "romus204/tree-sitter-manager.nvim", -- parser for syntax highlighting
      config = function()
        require("tree-sitter-manager").setup({
	  auto_install = true, -- auto install syntax highlighting for new filetypes
	})
      end,
    },
    {
      "nvim-neo-tree/neo-tree.nvim",
      branch = "v3.x",
      dependencies = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "nvim-tree/nvim-web-devicons", -- optional, but recommended
      },
      lazy = false, -- neo-tree will lazily load itself
    }
  }
)

vim.lsp.config["ruff"] = {
  cmd = { "ruff", "server" },
  filetypes = { "python" },
  root_markers = { 
    "pyproject.toml",
    "setup.py",
    "setup.cfg",
    ".git"
  }

vim.lsp.config["pyright"] = {
  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_markers = { 
    "pyproject.toml",
    "setup.py",
    "setup.cfg",
    ".git"
  }
}

vim.lsp.enable("ruff")
vim.lsp.enable("pyright")
vim.cmd.colorscheme('token')
