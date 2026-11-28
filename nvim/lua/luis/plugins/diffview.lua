-- Code review: full-branch diffs, file history and 3-way merges.
-- Inside diffview: <tab>/<s-tab> next/previous file, ]c/[c between hunks,
-- g? shows every keymap.
return {
	"sindrets/diffview.nvim",
	cmd = { "DiffviewOpen", "DiffviewFileHistory" },
	keys = {
		{ "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diff: uncommitted changes" },
		-- origin/HEAD = the remote's default branch (main or master).
		-- If missing: git remote set-head origin --auto
		{ "<leader>gr", "<cmd>DiffviewOpen origin/HEAD...HEAD<cr>", desc = "Review: branch vs base" },
		{ "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "File history" },
		{ "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "Repo history" },
		{ "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "Close diffview" },
	},
	opts = {
		enhanced_diff_hl = true,
	},
}
