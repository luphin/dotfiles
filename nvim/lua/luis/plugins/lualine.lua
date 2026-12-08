-- "src/…/c/terminal.zig": relative path, keeping the first dir and the last `len` parts
local function pretty_path(len)
	len = len or 3
	return function()
		local path = vim.fn.expand("%:~:.")
		if path == "" then
			return ""
		end
		local parts = vim.split(path, "/", { plain = true })
		if #parts > len then
			parts = { parts[1], "…", unpack(parts, #parts - len + 2, #parts) }
		end
		if vim.bo.modified then
			parts[#parts] = parts[#parts] .. " [+]"
		end
		return table.concat(parts, "/")
	end
end

return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons", "folke/trouble.nvim" },
	event = "VeryLazy",
	config = function()
		-- Breadcrumb of the current LSP/treesitter symbol ("> terminal")
		local symbols = require("trouble").statusline({
			mode = "symbols",
			groups = {},
			title = false,
			filter = { range = true },
			format = "{kind_icon}{symbol.name:Normal}",
			hl_group = "lualine_c_normal",
		})

		require("lualine").setup({
			options = {
				theme = "gruvbox_dark",
				globalstatus = true,
				-- powerline arrows between sections, thin chevrons between components
				-- section_separators = { left = "", right = "" },
				-- component_separators = { left = "", right = "" },
				-- disabled_filetypes = { statusline = { "alpha", "snacks_dashboard" } },
			},
			sections = {
				lualine_a = { "mode" },
				lualine_b = { "branch", "diff", "diagnostics"},
				lualine_c = {
					{ "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
					{ pretty_path(3) },
					{ symbols.get, cond = symbols.has },
				},
			},
			extensions = { "nvim-tree", "lazy" },
		})
	end,
}
