local function builtin(picker, opts)
	return function()
		require("telescope.builtin")[picker](opts)
	end
end

vim.keymap.set("n", "<leader>ff", builtin("find_files", { hidden = true }), { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", builtin("live_grep"), { desc = "Grep in the workspace" })
-- no prompt, so <Esc> cannot leave an empty search behind
vim.keymap.set("n", "<leader>fw", builtin("grep_string"), { desc = "Grep for the word under the cursor" })
vim.keymap.set("x", "<leader>fw", builtin("grep_string"), { desc = "Grep for the selection" })
vim.keymap.set("n", "<leader>fb", builtin("buffers"), { desc = "Find open buffers" })
vim.keymap.set("n", "<leader>fh", builtin("help_tags"), { desc = "Find help tags" })
vim.keymap.set("n", "<leader>fr", builtin("resume"), { desc = "Resume the last picker" })
