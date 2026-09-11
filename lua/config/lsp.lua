-- Advertise cmp's extra client capabilities to every server
local capabilities = require("cmp_nvim_lsp").default_capabilities()

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("config.lsp", { clear = true }),
	callback = function(ev)
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buf = ev.buf, desc = "Go to definition" })

		-- Overrides the global grr: the loclist survives the DiagnosticChanged qflist rewrite
		vim.keymap.set("n", "grr", function()
			vim.lsp.buf.references(nil, { loclist = true })
		end, { buf = ev.buf, desc = "Go to references" })
	end,
})

-- metals is not handled by mason
require("config.metals")
