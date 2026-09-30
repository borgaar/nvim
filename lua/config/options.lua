vim.o.number = true
vim.o.relativenumber = true

vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

vim.o.swapfile = false
vim.o.undofile = true

vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = false

vim.o.termguicolors = true
vim.o.signcolumn = "yes"
vim.o.colorcolumn = "88"
vim.o.textwidth = 88
vim.opt.formatoptions:remove("t")
vim.o.wrap = false

vim.o.scrolloff = 4
vim.o.sidescrolloff = 4

vim.o.updatetime = 50

vim.o.autocomplete = true
vim.o.autocompletedelay = 50
vim.o.completeopt = "menuone,noselect,popup,fuzzy"
vim.o.complete = "o"
vim.o.pummaxwidth = 60

-- nvim-metals shows setup messages from a FileType autocmd, which `F` suppresses
vim.opt.shortmess:remove("F")

-- `tinymist preview` needs this
vim.o.backupcopy = "yes"

-- Show the most severe diagnostic's sign when several share a line
vim.diagnostic.config({ severity_sort = true })
