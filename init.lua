
-- ==========================================
-- Neovim From Scratch
-- Neovim 0.12.6
-- ==========================================

vim.cmd("filetype on")

-- Cargar configuraciones principales
require("core.options")
require("themes.shien")
require("core.keymaps")
require("core.autocmds")
require("core.lsp")

-- Gestión de plugins
require("core.plugins")

-- Configuración de plugins
require("plugins.devicons")
require("plugins.oil")
require("plugins.telescope")
require("plugins.treesitter")
require("plugins.gitsigns")
