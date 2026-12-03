-- ==========================================
-- TREESITTER: ANALISIS DE SINTAXIS
-- ==========================================

require("nvim-treesitter").setup()

-- Activar resaltado al abrir archivos compatibles
vim.api.nvim_create_autocmd("FileType", {
    pattern = {
        "lua",
        "python",
        "c",
        "sh",
        "javascript",
        "html",
        "css",
        "json",
        "yaml",
        "toml",
        "markdown",
        "kdl",
    },
    callback = function(args)
        pcall(vim.treesitter.start, args.buf)
    end,
})
