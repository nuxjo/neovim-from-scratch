-- ==========================================
-- TELESCOPE: BUSCADOR INTERACTIVO
-- ==========================================

local actions = require("telescope.actions")

require("telescope").setup({
	defaults = {
		prompt_prefix = " Buscar: ",
		selection_caret = "➤ ",
		sorting_strategy = "ascending",

		mappings = {
			i = {
				["<C-n>"] = false,
				["<C-p>"] = false,
				["<C-j>"] = actions.move_selection_next,
				["<C-k>"] = actions.move_selection_previous,
			},
		},

		layout_config = {
			horizontal = {
				prompt_position = "top",
				preview_width = 0.55,
			},
		},

		file_ignore_patterns = {
			"%.git/",
			"node_modules",
			"config%-backup/",
		},

		vimgrep_arguments = {
			"rg",
			"--color=never",
			"--no-heading",
			"--with-filename",
			"--line-number",
			"--column",
			"--smart-case",
			"--hidden",
			"-g",
			"!.git",
			"-g",
			"!node_modules",
			"-g",
			"!config-backup",
		},
	},

	pickers = {
		find_files = {
			hidden = true,
		},
	},
})
