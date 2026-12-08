-- snacks.nvim: replaces dressing.nvim (archived) for vim.ui.input and vim.ui.select,
-- and renders images/diagrams in markdown. Indent guides are configured in indent_line.lua.
--   input  -> floating prompt for LSP rename (<leader>rn)
--   picker -> vim.ui.select menus such as code actions (<leader>ca)
--   image  -> inline images, Mermaid and LaTeX in markdown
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
		-- Inline images, Mermaid diagrams and LaTeX math in markdown (kitty graphics).
		-- Needs: brew install imagemagick mermaid-cli
		image = { enabled = true },
	},
}
