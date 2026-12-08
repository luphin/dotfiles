-- Seamless ctrl+h/j/k/l navigation between nvim windows and multiplexer panes.
--   * tmux: delegate to vim-tmux-navigator.
--   * Rex:  move between nvim windows; at the edge, ask Rex to move focus
--           (`rex focus <dir>`). Rex's init.lua forwards ctrl+h/j/k/l to nvim,
--           so without this nvim never hands focus back to Rex.
--   * else: plain window navigation.

local tmux_cmd = { h = "TmuxNavigateLeft", j = "TmuxNavigateDown", k = "TmuxNavigateUp", l = "TmuxNavigateRight" }
local rex_dir = { h = "left", j = "down", k = "up", l = "right" }

local function rex_bin()
	local dir = vim.env.REX_BIN_DIR
	if dir and vim.uv.fs_stat(dir .. "/rex") then
		return dir .. "/rex"
	end
	return "rex"
end

local function navigate(key)
	if vim.env.TMUX then
		vim.cmd(tmux_cmd[key])
		return
	end

	local win = vim.api.nvim_get_current_win()
	pcall(vim.cmd.wincmd, key)

	if vim.api.nvim_get_current_win() == win and vim.env.REX_BLOCK then
		-- Async so nvim never blocks on the Rex server.
		vim.system({ rex_bin(), "focus", rex_dir[key] }, { text = true })
	end
end

local function previous()
	if vim.env.TMUX then
		vim.cmd("TmuxNavigatePrevious")
	else
		pcall(vim.cmd.wincmd, "p")
	end
end

return {
	"christoomey/vim-tmux-navigator",
	cmd = {
		"TmuxNavigateLeft",
		"TmuxNavigateDown",
		"TmuxNavigateUp",
		"TmuxNavigateRight",
		"TmuxNavigatePrevious",
	},
	init = function()
		-- We define the mappings ourselves.
		vim.g.tmux_navigator_no_mappings = 1
	end,
	keys = {
		{ "<c-h>", function() navigate("h") end, desc = "Navigate left (nvim/tmux/Rex)" },
		{ "<c-j>", function() navigate("j") end, desc = "Navigate down (nvim/tmux/Rex)" },
		{ "<c-k>", function() navigate("k") end, desc = "Navigate up (nvim/tmux/Rex)" },
		{ "<c-l>", function() navigate("l") end, desc = "Navigate right (nvim/tmux/Rex)" },
		{ "<c-\\>", previous, desc = "Navigate to previous window" },
	},
}
