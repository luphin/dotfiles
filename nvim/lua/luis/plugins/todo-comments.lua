return{
  "folke/todo-comments.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {

		vim.keymap.set("n", "]t", function()
			require("todo-comments").jump_next()
		end, { desc = "Next todo comment" }),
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

		vim.keymap.set("n", "[t", function()
			require("todo-comments").jump_prev()
		end, { desc = "Previous todo comment" }),

		-- You can also specify a list of valid jump keywords

		vim.keymap.set("n", "]t", function()
			require("todo-comments").jump_next({keywords = { "ERROR", "WARNING" }})
		end, { desc = "Next error/warning todo comment" }),
  }
}
