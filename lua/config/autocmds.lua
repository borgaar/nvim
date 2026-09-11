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

-- disable autocomplete in prompt windows like telescope
vim.api.nvim_create_autocmd("FileType", {
	group = group,
	callback = function(ev)
		if vim.bo[ev.buf].buftype == "prompt" then
			vim.bo[ev.buf].autocomplete = false
		end
	end,
})
