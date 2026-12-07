
-- ==========================================
-- OPENCODE: ASISTENTE DE IA
-- ==========================================

-- Configuración de Snacks
require("snacks").setup({})

-- Terminal integrada
local opencode_cmd = "opencode"

local snacks_terminal_opts = {
    win = {
        position = "right",
        enter = false,
    },
}

-- Configuración de OpenCode
vim.g.opencode_opts = {
    server = {
        start = function()
            require("snacks.terminal").open(
                opencode_cmd,
                snacks_terminal_opts
            )
        end,
    },
}

-- Consultar OpenCode
vim.keymap.set({ "n", "x" }, "<leader>ai", function()
    require("opencode").ask("@this: ")
end, { desc = "IA: Consultar OpenCode" })

-- Seleccionar acciones
vim.keymap.set({ "n", "x" }, "<leader>as", function()
    require("opencode").select()
end, { desc = "IA: Seleccionar acción" })

-- Mostrar / ocultar OpenCode
vim.keymap.set({ "n", "t" }, "<C-.>", function()
    require("snacks.terminal").toggle(
        opencode_cmd,
        snacks_terminal_opts
    )
end, { desc = "OpenCode: Mostrar / Ocultar" })
