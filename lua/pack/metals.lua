local metals = require("metals")

local config = metals.bare_config()

-- 1.6.8 regressed Scala 2.12 completions: the presentation compiler throws
-- ServiceConfigurationError on scala.meta.tokenizers.Tokenize and returns nothing
config.settings = {
	serverVersion = "1.6.7",
}

config.init_options.statusBarProvider = "off"

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("pack.metals", { clear = true }),
	pattern = { "scala", "sbt" },
	callback = function()
		metals.initialize_or_attach(config)
	end,
})
