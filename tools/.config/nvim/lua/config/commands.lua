-- Custom user commands, available in the command palette.
local completion_enabled = true
local default_cmp_enabled

vim.api.nvim_create_user_command("ToggleCompletion", function()
	local cmp = require("cmp")
	if default_cmp_enabled == nil then
		default_cmp_enabled = cmp.get_config().enabled
	end

	completion_enabled = not completion_enabled
	cmp.setup({ enabled = completion_enabled and default_cmp_enabled or false })
	if not completion_enabled then
		cmp.abort()
	end

	vim.notify("Completion " .. (completion_enabled and "enabled" or "disabled"))
end, { desc = "Toggle nvim-cmp completion for this session" })

vim.api.nvim_create_user_command("ToggleDiagnostics", function()
	local enabled = not vim.diagnostic.is_enabled()
	vim.diagnostic.enable(enabled)
	vim.notify("Diagnostics " .. (enabled and "enabled" or "disabled"))
end, { desc = "Toggle diagnostics for this session" })

local exam_state

vim.api.nvim_create_user_command("ToggleExamMode", function()
	local cmp = require("cmp")
	if exam_state == nil then
		if default_cmp_enabled == nil then
			default_cmp_enabled = cmp.get_config().enabled
		end
		exam_state = {
			diagnostics = vim.diagnostic.is_enabled(),
			completion = cmp.get_config().enabled,
			completion_enabled = completion_enabled,
		}
		vim.diagnostic.enable(false)
		completion_enabled = false
		cmp.setup({ enabled = false })
		cmp.abort()
		vim.notify("Exam mode enabled")
	else
		vim.diagnostic.enable(exam_state.diagnostics)
		completion_enabled = exam_state.completion_enabled
		cmp.setup({ enabled = exam_state.completion })
		exam_state = nil
		vim.notify("Exam mode disabled")
	end
end, { desc = "Toggle exam mode (diagnostics and completion) for this session" })
