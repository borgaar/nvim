local metals = require("metals")

local config = metals.bare_config()

config.init_options.statusBarProvider = "off"

local group = vim.api.nvim_create_augroup("pack.metals", { clear = true })

local function is_metals_filetype(buf)
	local ft = vim.bo[buf].filetype
	return ft == "scala" or ft == "sbt"
end

vim.api.nvim_create_autocmd("FileType", {
	group = group,
	pattern = { "scala", "sbt" },
	callback = function()
		metals.initialize_or_attach(config)
	end,
})

-- properly attach to new files
vim.api.nvim_create_autocmd("BufWritePost", {
	group = group,
	callback = function(args)
		if not is_metals_filetype(args.buf) or #vim.lsp.get_clients({ bufnr = args.buf, name = "metals" }) > 0 then
			return
		end
		vim.api.nvim_buf_call(args.buf, function()
			metals.initialize_or_attach(config)
		end)
	end,
})
