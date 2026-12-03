

-- ==========================================
-- NVIM-WEB-DEVICONS
-- Iconos para archivos y carpetas
-- ==========================================

require("nvim-web-devicons").setup({
    default = true,
    color_icons = true,
    strict = true,

    override_by_extension = {
        lua = {
            icon = "",
            color = "#C5A6D8",
            name = "Lua",
        },
        py = {
            icon = "",
            color = "#829BB5",
            name = "Python",
        },
        c = {
            icon = "",
            color = "#91AFC5",
            name = "C",
        },
        js = {
            icon = "",
            color = "#D6B58C",
            name = "JavaScript",
        },
        json = {
            icon = "",
            color = "#C5A6D8",
            name = "Json",
        },
        md = {
            icon = "",
            color = "#B9B5C4",
            name = "Markdown",
        },
        sh = {
            icon = "",
            color = "#A9B99A",
            name = "Shell",
        },
    },
})

local devicons = require("nvim-web-devicons")

-- Colores base y excepciones de Shien
local neutral = "#B5AFC2"

local palette = {
    Lua = "#C5A6D8",
    Python = "#829BB5",
    C = "#91AFC5",
    JavaScript = "#D6B58C",
    Json = "#C5A6D8",
    Markdown = "#B9B5C4",
    Bash = "#A9B99A",
    Bashrc = "#A9B99A",
}

local function apply_icon_palette()
    local applied = {}

    for _, icon_data in pairs(devicons.get_icons()) do
        local name = icon_data.name

        if name and not applied[name] then
            vim.api.nvim_set_hl(0, "DevIcon" .. name, {
                fg = palette[name] or neutral,
            })

            applied[name] = true
        end
    end
end

-- Aplicar al iniciar
apply_icon_palette()

-- Mantener la paleta al cambiar el esquema
local group = vim.api.nvim_create_augroup(
    "ShienDeviconPalette",
    { clear = true }
)

vim.api.nvim_create_autocmd("ColorScheme", {
    group = group,
    callback = apply_icon_palette,
})

vim.api.nvim_create_autocmd("OptionSet", {
    group = group,
    pattern = "background",
    callback = apply_icon_palette,
})

