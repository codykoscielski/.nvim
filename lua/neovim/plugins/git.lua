return {
	{
		"tpope/vim-fugitive",
		cmd = { "Git", "G", "Gdiffsplit", "Gread", "Gwrite", "GBrowse" },
		keys = { { "<leader>gs", "<cmd>Git<cr>", desc = "Fugitive status" } },
	},

	{
		"lewis6991/gitsigns.nvim",
		event = "BufReadPre",
		opts = {
			current_line_blame_opts = { delay = 300 },
			on_attach = function(buf)
				local gs = require("gitsigns")
				local function map(mode, l, r, desc)
					vim.keymap.set(mode, l, r, { buffer = buf, desc = desc })
				end
				map("n", "]h", function() gs.nav_hunk("next") end, "Next hunk")
				map("n", "[h", function() gs.nav_hunk("prev") end, "Prev hunk")
				map({ "n", "v" }, "<leader>gh", gs.stage_hunk, "Stage hunk")
				map({ "n", "v" }, "<leader>gr", gs.reset_hunk, "Reset hunk")
				map("n", "<leader>gp", gs.preview_hunk_inline, "Preview hunk")
				map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Blame line")
				map("n", "<leader>gt", gs.toggle_current_line_blame, "Toggle inline blame")
				map("n", "<leader>gd", gs.diffthis, "Diff this")
				map({ "o", "x" }, "ih", gs.select_hunk, "Select hunk")
			end,
		},
	},
}
