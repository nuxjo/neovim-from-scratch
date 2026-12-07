-- ==========================================
-- GESTOR NATIVO DE PLUGINS
-- Neovim 0.12+
-- ==========================================

-- Instalar y cargar plugins
vim.pack.add({
    -- Explorador de archivos
    "https://github.com/stevearc/oil.nvim",

    -- Iconos
    "https://github.com/nvim-tree/nvim-web-devicons",

    -- dependencia de Telescope
    "https://github.com/nvim-lua/plenary.nvim",

    -- Buscador
    "https://github.com/nvim-telescope/telescope.nvim",

    -- Resaltado y análisis de sintaxis
    "https://github.com/nvim-treesitter/nvim-treesitter",

    -- Integración visual con Git
    "https://github.com/lewis6991/gitsigns.nvim",

    -- Debugging
    "https://github.com/mfussenegger/nvim-dap",

    -- Interfaz visual de debugging
    "https://github.com/rcarriga/nvim-dap-ui",

    -- Dependencia de nvim-dap-ui
    "https://github.com/nvim-neotest/nvim-nio",

    -- Terminal integrada para OpenCode
    "https://github.com/folke/snacks.nvim",

    -- Integración con OpenCode
    "https://github.com/nickjvandyke/opencode.nvim",

    -- Renderizado de Markdown
    "https://github.com/MeanderingProgrammer/render-markdown.nvim",

    -- Barra de estado
    "https://github.com/nvim-lualine/lualine.nvim",

}, {
    load = true,
})
