-- ==========================================
-- Neovim From Scratch
-- Neovim 0.12.7
-- ==========================================

vim.cmd("filetype on")

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Configuraciones principales
require("core.options")
require("themes.shien")
require("core.autocmds")
require("core.lsp")

-- Gestión de plugins
require("core.plugins")

-- Atajos de teclado
require("core.keymaps")

-- Configuración de plugins
require("plugins.devicons")
require("plugins.oil")
require("plugins.telescope")
require("plugins.treesitter")
require("plugins.render-markdown")
require("plugins.lualine")
require("plugins.gitsigns")
require("plugins.dap")
require("plugins.dap-ui")
require("plugins.opencode")

