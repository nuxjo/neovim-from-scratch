-- ==========================================
-- LSP: SERVIDORES DE LENGUAJES
-- ==========================================
-- Autocompletado nativo mediante LSP
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)

        if client and client:supports_method("textDocument/completion") then
            vim.lsp.completion.enable(true, client.id, args.buf, {
                autotrigger = true,
            })
        end
    end,
})

vim.lsp.enable("lua_ls")

-- ==========================================
-- DIAGNOSTICOS: VISUALIZACION
-- ==========================================

vim.diagnostic.config({
    signs = true,
    underline = true,

    float = {
        border = "rounded",
        source = true,
    },
})

local variable_prueba = 123
local prueba_uno = 1
local prueba_dos = 2
