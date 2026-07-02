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
      "mfussenegger/nvim-jdtls" -- java lsp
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
  filetypes = { "python", "py" },
  root_markers = { "__pycache__", "setup.py", ".git", ".gitignore" }
}

vim.lsp.config["pyright"] = {
  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { "python", "py" },
  root_markers = { "__pycache__", "setup.py", ".git", ".gitignore" }
}

-- I don't think any of the jdtls lsp stuff is working ...
-- unique workspace per project
local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
local workspace_dir = vim.fn.stdpath("data") .. "/jdtls-workspace/" .. project_name
vim.lsp.config["nvim-jdtls"] = {
  cmd = {
    "java",
    "-Declipse.application=org.eclipse.jdt.ls.core.id1",
    "-Dosgi.bundles.defaultStartLevel=4",
    "-Declipse.product=org.eclipse.jdt.ls.core.product",
    "-Dlog.level=ALL",
    "-Xmx1G",
    "--add-modules=ALL-SYSTEM",
    "--add-opens java.base/java.util=ALL-UNNAMED",
    "--add-opens java.base/java.lang=ALL-UNNAMED",
    "-jar ~/.vscode-server/extensions/redhat.java-1.55.0-linux-x64/server/plugins/org.eclipse.equinox.launcher_1.7.200.v20260619-2039.jar", -- this is just where jdtls is installed as vscode extension pack for java
    "-configuration ~/.vscode-server/extensions/redhat.java-1.55.0-linux-x64/server/config_linux",
    "-data", workspace_dir
  },
  filetypes = { "java" },
  root_markers = { ".git", "mvnw", "pom.xml", "build.gradle" }
}

vim.lsp.enable("ruff")
vim.lsp.enable("pyright")
vim.cmd.colorscheme("token")
vim.lsp.enable("jdtls")
