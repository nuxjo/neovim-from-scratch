-- ==========================================
-- CONFIGURACIÓN DE OIL: EXPLORADOR DE ARCHIVOS
-- ==========================================

require("oil").setup({
 -- Mostrar iconos
    columns = {
        "icon",
    },

    -- Mostrar archivos ocultos
    view_options = {
        show_hidden = true,
    },

    -- Keymaps
    keymaps = {
        ["q"] = "actions.close",
    },
})
