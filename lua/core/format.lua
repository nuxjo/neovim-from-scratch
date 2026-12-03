local M = {}

-- Formateadores según el tipo de archivo
local formatters = {
	lua = { "stylua" },
	python = { "black" },
	javascript = { "prettier", "--write" },
	javascriptreact = { "prettier", "--write" },
	typescript = { "prettier", "--write" },
	typescriptreact = { "prettier", "--write" },
	c = { "clang-format", "-i" },
	cpp = { "clang-format", "-i" },
	sh = { "shfmt", "-w" },
	bash = { "shfmt", "-w" },
}

function M.format()
	local filetype = vim.bo.filetype
	local formatter = formatters[filetype]
	local file = vim.fn.expand("%:p")

	if not formatter then
		vim.notify("No hay formateador para " .. filetype, vim.log.levels.WARN)
		return
	end

	if file == "" then
		vim.notify("El archivo no tiene nombre", vim.log.levels.ERROR)
		return
	end

	vim.cmd("write")

	local command = vim.list_extend(vim.deepcopy(formatter), { file })
	local output = vim.fn.system(command)
	local exit_code = vim.v.shell_error

	if exit_code ~= 0 then
		vim.notify(("Error al ejecutar %s:\n%s"):format(command[1], output), vim.log.levels.ERROR)
		return
	end

	vim.cmd("edit!")
	vim.notify("Archivo formateado", vim.log.levels.INFO)
end

return M
