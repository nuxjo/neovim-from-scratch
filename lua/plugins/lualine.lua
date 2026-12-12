-- ==========================================
-- LUALINE: BARRA DE ESTADO
-- Tema Shien-Deep-Graphite
-- ==========================================

local colors = {
    bg = "#111216",
    surface = "#1B1D23",
    primary = "#9185AD",
    fg = "#C8C7CE",
}

local shien = {
    normal = {
        a = { fg = colors.bg, bg = colors.primary, gui = "bold" },
        b = { fg = colors.fg, bg = colors.surface },
        c = { fg = colors.fg, bg = colors.surface },
    },
    insert = {
        a = { fg = colors.bg, bg = colors.primary, gui = "bold" },
    },
    visual = {
        a = { fg = colors.bg, bg = colors.primary, gui = "bold" },
    },
    replace = {
        a = { fg = colors.bg, bg = colors.primary, gui = "bold" },
    },
    command = {
        a = { fg = colors.bg, bg = colors.primary, gui = "bold" },
    },
    inactive = {
        a = { fg = colors.fg, bg = colors.surface },
        b = { fg = colors.fg, bg = colors.bg },
        c = { fg = colors.fg, bg = colors.bg },
    },
}

-- Colores de indicadores Git
vim.api.nvim_set_hl(0, "ShienDiffAdd", {
    fg = "#A9B99A",
})

vim.api.nvim_set_hl(0, "ShienDiffChange", {
    fg = "#9185AD",
})

vim.api.nvim_set_hl(0, "ShienDiffRemove", {
    fg = "#B58B91",
})

require("lualine").setup({
    options = {
        theme = shien,
        component_separators = "",
        section_separators = "",
        globalstatus = true,
    },

    sections = {
        lualine_a = { "mode" },
        lualine_b = {
    "branch",
    {
        "diff",
        diff_color = {
            added = "ShienDiffAdd",
            modified = "ShienDiffChange",
            removed = "ShienDiffRemove",
        },
    },
},

lualine_c = {
    {
        "filename",
        path = 1,
    },
},

        lualine_x = { "diagnostics", "filetype" },
        lualine_y = { "encoding", "fileformat" },
        lualine_z = { "progress", "location" },
    },
})
