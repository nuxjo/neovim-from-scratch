
-- ==========================================
-- AUTOCOMANDOS
-- ==========================================

local autocmd = vim.api.nvim_create_autocmd

-- Quitar espacios innecesarios al guardar
autocmd("BufWritePre", {
    pattern = "*",
    callback = function()
        local view = vim.fn.winsaveview()

        vim.cmd([[%s/\s\+$//e]])

        vim.fn.winrestview(view)
    end,
    desc = "Eliminar espacios finales al guardar"
})

-- Resaltar texto copiado
autocmd("TextYankPost", {
    callback = function()
        vim.highlight.on_yank()
    end,
    desc = "Resaltar texto copiado"
})

-- LSP: resaltar referencias automáticamente
vim.api.nvim_create_autocmd("CursorHold", {
    callback = function()
        for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
            if client:supports_method("textDocument/documentHighlight") then
                vim.lsp.buf.document_highlight()
                break
            end
        end
    end,
})

vim.api.nvim_create_autocmd("CursorMoved", {
    callback = function()
        vim.lsp.buf.clear_references()
    end,
})

-- Detectar archivos de servicios systemd
autocmd("BufRead", {
    pattern = "*.service",
    callback = function()
        vim.bo.filetype = "systemd"
    end,
    desc = "Detectar archivos systemd"
})
