local prettier = { "prettier" }

require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		json = prettier,
		jsonc = prettier,
		javascript = prettier,
		javascriptreact = prettier,
		typescript = prettier,
		typescriptreact = prettier,
		sh = { "shuck" },
	},
	format_on_save = {
		timeout_ms = 1000,
		lsp_format = "fallback",
	},
	formatters = {
		shuck = {
			command = "shuck",
			args = { "format", "--stdin-filename", "$FILENAME" },
		},
	},
})

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
	require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer or selection" })
