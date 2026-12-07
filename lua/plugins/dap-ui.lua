-- ==========================================
-- DAP UI: INTERFAZ VISUAL DE DEPURACION
-- ==========================================

local dap = require("dap")
local dapui = require("dapui")

dapui.setup()

-- Abrir interfaz al iniciar la depuración
dap.listeners.after.event_initialized["dapui_config"] = function()
    dapui.open()
end
