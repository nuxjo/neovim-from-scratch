-- ==========================================
-- ATAJOS PERSONALIZADOS
-- ==========================================

local map = vim.keymap.set


-- Guardar
map("n", "<leader>w", "<cmd>write<cr>", {
	desc = "Guardar archivo",
})

-- Salir
map("n", "<leader>q", "<cmd>quit<cr>", {
	desc = "Cerrar ventana",
})

-- Limpiar búsqueda
map("n", "<Esc>", "<cmd>nohlsearch<cr>", {
	desc = "Limpiar resaltado de búsqueda",
})

-- Mover líneas seleccionadas
map("v", "J", ":m '>+1<cr>gv=gv", {
	desc = "Mover selección hacia abajo",
})

map("v", "K", ":m '<-2<cr>gv=gv", {
	desc = "Mover selección hacia arriba",
})

-- Mantener centrado al navegar
map("n", "<C-d>", "<C-d>zz", {
    desc = "Bajar media pantalla y centrar",
})

map("n", "<C-u>", "<C-u>zz", {
    desc = "Subir media pantalla y centrar",
})

map("n", "n", "nzzzv", {
    desc = "Siguiente resultado de búsqueda y centrar",
})

map("n", "N", "Nzzzv", {
    desc = "Resultado anterior de búsqueda y centrar",
})

-- Divisiones
map("n", "<leader>sv", "<cmd>vsplit<cr>", {
	desc = "División vertical",
})

map("n", "<leader>sh", "<cmd>split<cr>", {
	desc = "División horizontal",
})

-- Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Buscar archivos" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Buscar texto en archivos" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Buscar buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Buscar en la ayuda" })

-- Diagnosticos LSP
map("n", "<leader>d", function()
    local bufnr, winid = vim.diagnostic.open_float({
        focusable = true,
        border = "rounded",
        source = true,
    })

    if bufnr and winid then
        vim.api.nvim_set_current_win(winid)

        local function close_float()
            if vim.api.nvim_win_is_valid(winid) then
                vim.api.nvim_win_close(winid, true)
            end
        end

        vim.keymap.set("n", "q", close_float, {
            buffer = bufnr,
            silent = true,
        })

        vim.keymap.set("n", "<Esc>", close_float, {
            buffer = bufnr,
            silent = true,
        })
    end
end, {
    desc = "Mostrar diagnóstico",
})

map("n", "]d", function()
	vim.diagnostic.jump({ count = 1 })
end, {
	desc = "Siguiente diagnóstico",
})

map("n", "[d", function()
	vim.diagnostic.jump({ count = -1 })
end, {
	desc = "Diagnóstico anterior",
})

-- Navegación y acciones LSP

map("n", "gd", vim.lsp.buf.definition, {
    desc = "Ir a la definición",
})

map("n", "gr", vim.lsp.buf.references, {
    desc = "Buscar referencias",
})

map("n", "K", vim.lsp.buf.hover, {
    desc = "Mostrar documentación",
})

map("n", "<leader>rn", vim.lsp.buf.rename, {
    desc = "Renombrar símbolo",
})

map("n", "<leader>ds", vim.lsp.buf.document_symbol, {
    desc = "Buscar símbolos del documento",
})

-- Code Actions
map("n", "<leader>ca", vim.lsp.buf.code_action, {
	desc = "Acciones de código",
})

-- Oil: explorador de archivos
map("n", "<leader>e", "<cmd>Oil<cr>", {
	desc = "Abrir explorador de archivos",
})

-- Navegación entre buffers
map("n", "<S-h>", "<cmd>bprevious<cr>", {
	desc = "Buffer anterior",
})

map("n", "<S-l>", "<cmd>bnext<cr>", {
	desc = "Buffer siguiente",
})

-- Gestión de buffers
map("n", "<leader>bd", "<cmd>bdelete<cr>", {
	desc = "Cerrar buffer actual",
})

-- Formateo de código
map("n", "<leader>f", function()
	require("core.format").format()
end, {
	desc = "Formatear archivo",
})

-- Fondo exclusivo de Lazygit
vim.api.nvim_set_hl(0, "LazygitNormal", {
    fg = "#C8C7CE",
    bg = "#15161B",
})

-- ==========================================
-- GIT: LAZYGIT
-- ==========================================

map("n", "<leader>gg", function()
    local buf = vim.api.nvim_create_buf(false, true)

    local width = math.floor(vim.o.columns * 0.85)
    local height = math.floor(vim.o.lines * 0.8)

    local row = math.floor((vim.o.lines - height) / 2)
    local col = math.floor((vim.o.columns - width) / 2)

    local win = vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        row = row,
        col = col,
        width = width,
        height = height,
        style = "minimal",
        border = "rounded",
    })

    -- Aplicar fondo exclusivo de Lazygit
    vim.wo[win].winhighlight = "Normal:LazygitNormal,NormalNC:LazygitNormal"

    vim.fn.termopen("lazygit", {
        on_exit = function()
            vim.schedule(function()
                if vim.api.nvim_win_is_valid(win) then
                    vim.api.nvim_win_close(win, true)
                end

                if vim.api.nvim_buf_is_valid(buf) then
                    vim.api.nvim_buf_delete(buf, { force = true })
                end
            end)
        end,
    })

    vim.cmd("startinsert")
end, {
    desc = "Abrir Lazygit",
})

-- ==========================================
-- DAP: DEPURACION
-- ==========================================

local dap = require("dap")

map("n", "<F5>", dap.continue, { desc = "DAP: Iniciar / Continuar" })
map("n", "<F10>", dap.step_over, { desc = "DAP: Siguiente línea" })
map("n", "<F11>", dap.step_into, { desc = "DAP: Entrar en función" })
map("n", "<F12>", dap.step_out, { desc = "DAP: Salir de función" })
map("n", "<leader>b", dap.toggle_breakpoint, { desc = "DAP: Alternar breakpoint" })
map("n", "<leader>B", function()
    dap.set_breakpoint(vim.fn.input("Condición del breakpoint: "))
end, { desc = "DAP: Breakpoint condicional" })
map("n", "<leader>du", dap.disconnect, { desc = "DAP: Desconectar" })
map("n", "<leader>dr", dap.repl.open, { desc = "DAP: Abrir REPL" })

-- Interfaz visual DAP
local dapui = require("dapui")

map("n", "<leader>dt", dapui.toggle, {
    desc = "DAP: Alternar interfaz visual",
})
