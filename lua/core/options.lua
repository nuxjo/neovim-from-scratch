
-- ==========================================
-- OPCIONES GENERALES
-- ==========================================

local opt = vim.opt

-- Interfaz
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.termguicolors = true
opt.showmode = false

-- Edición
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.smartindent = true
opt.breakindent = true
opt.autocomplete = true

-- Búsqueda
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Ventanas y comportamiento
opt.splitright = true
opt.splitbelow = true
opt.wrap = true
opt.scrolloff = 8
opt.sidescrolloff = 8

-- Archivos
opt.undofile = true
opt.swapfile = false
opt.backup = false

-- Rendimiento y respuesta
opt.updatetime = 250
opt.timeoutlen = 300

-- Portapapeles del sistema (Wayland)
opt.clipboard = "unnamedplus"

-- Apariencia de ventanas flotantes
opt.winborder = "rounded"

