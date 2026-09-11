-- Must precede plugin setup, which resolves keymaps at setup time
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.pack")
require("config.lsp")
