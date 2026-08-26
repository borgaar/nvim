require("smart-splits").setup()

local function resize(direction, amount)
	return function()
		require("smart-splits")["resize_" .. direction](amount)
	end
end

local function swap(direction)
	return function()
		require("smart-splits")["swap_buf_" .. direction]()
	end
end

vim.keymap.set("n", "<C-h>", resize("left", 5), { desc = "Resize split left" })
vim.keymap.set("n", "<C-j>", resize("down", 2), { desc = "Resize split down" })
vim.keymap.set("n", "<C-k>", resize("up", 2), { desc = "Resize split up" })
vim.keymap.set("n", "<C-l>", resize("right", 5), { desc = "Resize split right" })
vim.keymap.set("n", "<leader>h", swap("left"), { desc = "Swap buffer left" })
vim.keymap.set("n", "<leader>j", swap("down"), { desc = "Swap buffer down" })
vim.keymap.set("n", "<leader>k", swap("up"), { desc = "Swap buffer up" })
vim.keymap.set("n", "<leader>l", swap("right"), { desc = "Swap buffer right" })

vim.keymap.set(
	"n",
	"<A-i>",
	"<Cmd>FloatermNew --height=0.9 --width=0.6 --wintype=float<CR>",
	{ desc = "Open floating terminal" }
)
