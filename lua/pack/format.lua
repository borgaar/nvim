local prettier = { "prettier" }

require("conform").setup({
	formatters_by_ft = {
		c = { "clang_format" },
		cpp = { "clang_format" },
		lua = { "stylua" },
		json = prettier,
		jsonc = prettier,
		javascript = prettier,
		javascriptreact = prettier,
		typescript = prettier,
		typescriptreact = prettier,
		python = { "ruff_format", "ruff_organize_imports" },
		sh = { "shuck" },
	},
	format_on_save = {
		timeout_ms = 1000,
		lsp_format = "fallback",
	},
	formatters = {
		clang_format = {
			prepend_args = function(_, ctx)
				if vim.fs.find(".clang-format", { path = ctx.dirname, upward = true })[1] then
					return { "--style=file" }
				end
				return { "--style={ BasedOnStyle: LLVM, IndentWidth: 4 }" }
			end,
		},
		shuck = {
			command = "shuck",
			args = { "format", "--stdin-filename", "$FILENAME" },
		},
	},
})

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
	require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer or selection" })
