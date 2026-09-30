local parsers = {
	"bash",
	"c",
	"c_sharp",
	"cpp",
	"css",
	"diff",
	"gitcommit",
	"go",
	"html",
	"java",
	"javascript",
	"json",
	"lua",
	"luadoc",
	"markdown",
	"markdown_inline",
	"python",
	"query",
	"rust",
	"scala",
	"toml",
	"tsx",
	"typescript",
	"typst",
	"vim",
	"vimdoc",
	"xml",
	"yaml",
}

require("nvim-treesitter").install(parsers)

-- automatically start treesitter highlighting for all installed parsers
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("pack.treesitter", { clear = true }),
	callback = function(args)
		local lang = vim.treesitter.language.get_lang(args.match) or args.match
		if vim.treesitter.language.add(lang) then
			vim.treesitter.start(args.buf, lang)
		end
	end,
})
