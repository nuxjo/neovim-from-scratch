-- ==========================================
-- RENDERIZADO DE MARKDOWN
-- ==========================================

require("render-markdown").setup({
    enabled = true,
    file_types = { "markdown" },

    heading = {
        enabled = true,
        sign = false,
        icons = { "", "", "", "", "", "" },
        position = "inline",
        width = "block",
        left_pad = 1,
        right_pad = 1,
    },
})

-- ==========================================
-- COLORES SHIEN
-- ==========================================

local hl = vim.api.nvim_set_hl

local headings = {
    "H1", "H2", "H3", "H4", "H5", "H6",
}

for i, name in ipairs(headings) do
    hl(0, "RenderMarkdown" .. name, {
        fg = i == 1 and "#9185AD" or "#C8C7CE",
        bold = true,
    })

    hl(0, "RenderMarkdown" .. name .. "Bg", {
        bg = "#1B1D23",
    })
end

-- ==========================================
-- TABLAS
-- ==========================================

hl(0, "RenderMarkdownTableHead", {
    fg = "#9185AD",
    bold = true,
})

hl(0, "RenderMarkdownTableRow", {
    fg = "#777985",
})
