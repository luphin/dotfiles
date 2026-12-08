-- return {
-- 	"lukas-reineke/indent-blankline.nvim",
-- 	main = "ibl",
-- 	---@module "ibl"
-- 	---@type ibl.config
-- 	opts = {
-- 		-- Every indent guide: dim, neutral color
-- 		indent = {
-- 			char = "│",
-- 			highlight = "IBLIndent",
-- 			smart_indent_cap = true,
-- 		},
-- 		-- Only the guide of the block the cursor is in (function, if, loop…)
-- 		scope = {
-- 			enabled = true,
-- 			char = "│",
-- 			highlight = {"Function", "Label"},
-- 			injected_languages = false,
-- 			show_start = true,
-- 			show_end = false,
-- 			priority = 500,
-- 		},
-- 	},
-- }

return {
  "folke/snacks.nvim",
  ---@type snacks.Config
  opts = {
		indent = {
			-- indent = {
			-- 	enabled = true,
			-- 	char = "│",
			-- 	hl = "SnacksIndent", -- dim color for all guides
			-- },
			-- scope = {
			-- 	enabled = true,
			-- 	char = "│",
			-- 	hl = "Function", -- color of the current block's guide
			-- 	underline = false,
			-- },
			-- animate = { enabled = false }, -- set true for the guide to "draw" itself
		}
  }
}
