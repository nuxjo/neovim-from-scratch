-- ==========================================
-- TEMA: SHIEN DEEP GRAPHITE
-- ==========================================

local colors = {
	bg = "#111216",
	surface = "#1B1D23",
	primary = "#9185AD",
}

local highlights = {
	Normal = { fg = "#D8D5DF", bg = colors.bg },
	NormalFloat = { fg = "#D8D5DF", bg = colors.surface },

	Comment = { fg = "#777481", italic = true },

	Constant = { fg = "#C5A6D8" },
	String = { fg = "#A9B99A" },
	Number = { fg = "#D6B58C" },

	Identifier = { fg = "#C4BED3" },
	Function = { fg = colors.primary },

	Statement = { fg = "#B5A5CC" },
	Keyword = { fg = "#B5A5CC" },
	Special = { fg = "#B5A5CC" },
	Type = { fg = "#A8B8C9" },

	Visual = { fg = "#c9c1d7", bg = "#494454" },
	CursorLine = { bg = "#1B1D23" },
	LineNr = { fg = "#686673" },
	CursorLineNr = { fg = colors.primary, bold = true },

	Delimiter = { fg = "#9185AD" },
	["@punctuation.bracket"] = { fg = "#9185AD" },
	["@constructor"] = { fg = "#9185AD" },

	-- Treesitter
	["@variable"] = { fg = "#D8D5DF" },
	["@function"] = { fg = colors.primary },
	["@function.call"] = { fg = colors.primary },
	["@keyword"] = { fg = "#B5A5CC" },
	["@string"] = { fg = "#A9B99A" },
	["@number"] = { fg = "#D6B58C" },
	["@comment"] = { fg = "#777481", italic = true },
	["@type"] = { fg = "#A8B8C9" },

	-- LSP: diagnósticos
	DiagnosticError = { fg = "#D18C96" },
	DiagnosticWarn = { fg = "#D6B58C" },
	DiagnosticInfo = { fg = "#A8B8C9" },
	DiagnosticHint = { fg = "#9185AD" },

	DiagnosticUnderlineError = { undercurl = true, sp = "#D18C96" },
	DiagnosticUnderlineWarn = { undercurl = true, sp = "#D6B58C" },
	DiagnosticUnderlineInfo = { undercurl = true, sp = "#A8B8C9" },
	DiagnosticUnderlineHint = { undercurl = true, sp = "#9185AD" },

	-- LSP: referencias
	LspReferenceText = { bg = "#34313F" },
	LspReferenceRead = { bg = "#34313F" },
	LspReferenceWrite = { bg = "#34313F" },

	-- Interfaz: ventanas y autocompletado
	FloatBorder = { fg = colors.primary, bg = colors.surface },

	Pmenu = { fg = "#D8D5DF", bg = colors.surface },
	PmenuSel = { fg = "#FFFFFF", bg = "#383943", bold = true },
	PmenuSbar = { bg = "#292832" },
	PmenuThumb = { bg = colors.primary },

	WinSeparator = { fg = "#383943" },

	-- Oil: carpetas
	OilDir = { fg = "#B9B5C4" },
	OilDirIcon = { fg = colors.primary, bold = true },

	-- Funciones incorporadas (built-in)
	["@function.builtin"] = { fg = "#A4BED6" },

	-- Variables incorporadas
	["@variable.builtin"] = { fg = "#A4BED6" },

	-- Llamadas a métodos
	["@function.method.call"] = { fg = "#A4BED6" },

	-- Tipos incorporados
	["@type.builtin"] = { fg = "#A4BED6" },

	-- Puntuación especial
	["@punctuation.special"] = { fg = "#A4BED6" },

	TelescopeBorder = { fg = colors.primary },
	TelescopeTitle = { fg = "#B5A5CC", bold = true },

	-- Quickfix / Location List
	qfFileName = { fg = colors.primary },
	qfLineNr = { fg = "#777481" },
	qfText = { fg = "#D8D5DF" },
	qfSeparator = { fg = "#777481" },
	QuickFixLine = { fg = "#D8D5DF", bg = "#34313F" },

	-- Mensajes y avisos de Neovim
	MsgArea = { fg = "#D8D5DF", bg = colors.bg },
	MoreMsg = { fg = colors.primary },
	Question = { fg = colors.primary },

	-- Barra de estado y separadores de mensajes
	StatusLine = { fg = "#D8D5DF", bg = colors.surface },
	StatusLineNC = { fg = "#777481", bg = colors.bg },
	MsgSeparator = { link = "StatusLine" },
	Directory = { fg = "#9e90b3" },
}

-- Aplicar tema
vim.o.background = "dark"
vim.cmd("highlight clear")

if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end

vim.g.colors_name = "shien"

for group, settings in pairs(highlights) do
	vim.api.nvim_set_hl(0, group, settings)
end
