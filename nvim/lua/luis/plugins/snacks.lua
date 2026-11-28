-- snacks.nvim: replaces dressing.nvim (archived) for vim.ui.input and vim.ui.select.
-- Only these two modules are enabled; every other snacks module stays off.
--   input  -> floating prompt for LSP rename (<leader>rn)
--   picker -> vim.ui.select menus such as code actions (<leader>ca)
return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		input = { enabled = true },
		picker = {
			enabled = true,
			ui_select = true,
		},
	},
}
