-- Keywords reconocidos (ejemplos):
-- BUG: este es un bug
-- INFO: informacion
-- WARNING: sera?
-- TESTING: testing?
-- OPTIM: TIME
-- ISSUE: sa
-- FIXIT: kasjdf
-- FIXME: ksdjf
-- HACK: hack
-- PERF: aaura?
-- NOTE: inromation
return {
	"folke/todo-comments.nvim",
	event = { "BufReadPost", "BufNewFile" },
	dependencies = { "nvim-lua/plenary.nvim" },
	opts = {},
	keys = {
		{ "]t", function() require("todo-comments").jump_next() end, desc = "Next todo comment" },
		{ "[t", function() require("todo-comments").jump_prev() end, desc = "Previous todo comment" },
		{
			"]e",
			function() require("todo-comments").jump_next({ keywords = { "ERROR", "WARNING" } }) end,
			desc = "Next error/warning todo comment",
		},
		{
			"[e",
			function() require("todo-comments").jump_prev({ keywords = { "ERROR", "WARNING" } }) end,
			desc = "Previous error/warning todo comment",
		},
	},
}
