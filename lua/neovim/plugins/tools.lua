return {
	-- Database client: MySQL/Postgres/SQLite/Redis. Reads DB_* from a Laravel .env via vim-dotenv.
	{
		"kristijanhusak/vim-dadbod-ui",
		dependencies = {
			{ "tpope/vim-dadbod", lazy = true },
			{ "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true },
		},
		cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
		keys = { { "<leader>ob", "<cmd>DBUIToggle<cr>", desc = "Database UI" } },
		init = function()
			vim.g.db_ui_use_nerd_fonts = 1
			vim.g.db_ui_save_location = vim.fn.stdpath("data") .. "/db_ui"
			vim.g.db_ui_use_nvim_notify = 1
		end,
	},

	-- REST / GraphQL / gRPC client for .http files (test your Go and Laravel APIs)
	{
		"mistweaverco/kulala.nvim",
		ft = { "http", "rest" },
		keys = {
			{ "<leader>Rs", desc = "Send request" },
			{ "<leader>Ra", desc = "Send all requests" },
			{ "<leader>Rb", desc = "Open scratchpad" },
		},
		opts = { global_keymaps = true, global_keymaps_prefix = "<leader>R" },
	},
}
