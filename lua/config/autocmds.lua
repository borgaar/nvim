local group = vim.api.nvim_create_augroup("config.autocmds", { clear = true })

-- forcibly reload from disk
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
	group = group,
	callback = function()
		if vim.fn.mode() == "n" then
			vim.cmd("silent! checktime")
		end
	end,
})
vim.api.nvim_create_autocmd("FileChangedShell", {
	group = group,
	callback = function()
		vim.v.fcs_choice = "reload"
	end,
})

-- reload qflist on diagnostic change
vim.api.nvim_create_autocmd("DiagnosticChanged", {
	group = group,
	callback = function()
		vim.diagnostic.setqflist({ open = false })
	end,
})
