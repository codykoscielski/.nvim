return {
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = { check_ts = true },
	},

	-- Add/change/delete surrounding quotes, brackets, tags: ys, cs, ds
	{ "kylechui/nvim-surround", event = "VeryLazy", opts = {} },

	-- Jump anywhere with s + two chars
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		opts = { modes = { search = { enabled = false } } },
		keys = {
			{ "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
			{ "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash treesitter" },
		},
	},

	{
		"folke/todo-comments.nvim",
		event = "BufReadPost",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {},
	},

	{
		"folke/trouble.nvim",
		cmd = "Trouble",
		opts = {},
		keys = {
			{ "<leader>tt", "<cmd>Trouble diagnostics toggle<cr>", desc = "Trouble: diagnostics" },
			{ "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics" },
			{ "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer diagnostics" },
			{ "<leader>xs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols outline" },
			{ "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix list" },
			{ "<leader>xt", "<cmd>Trouble todo toggle<cr>", desc = "TODOs" },
		},
	},

	{
		"mbbill/undotree",
		cmd = "UndotreeToggle",
		keys = { { "<leader>u", vim.cmd.UndotreeToggle, desc = "Undotree" } },
	},

	-- Inline color previews (CSS, Tailwind classes, hex codes)
	{
		"brenoprata10/nvim-highlight-colors",
		event = "BufReadPre",
		opts = { render = "virtual", virtual_symbol = "■", enable_tailwind = true },
	},

	-- Auto-close and rename paired HTML/Blade/JSX tags
	{ "windwp/nvim-ts-autotag", event = "InsertEnter", opts = {} },

	-- Detect tabstop/shiftwidth from the file
	{ "NMAC427/guess-indent.nvim", event = "BufReadPre", opts = {} },
}
