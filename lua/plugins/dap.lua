-- ==========================================
-- DAP: DEPURACION DE CODIGO
-- ==========================================

local dap = require("dap")

-- Adaptador de Python
dap.adapters.python = {
    type = "executable",
    command = "python",
    args = { "-m", "debugpy.adapter" },
}

-- Configuración de depuración para Python
dap.configurations.python = {
    {
        type = "python",
        request = "launch",
        name = "Ejecutar archivo Python",
        program = "${file}",
        pythonPath = function()
            return "python"
        end,
    },
}
