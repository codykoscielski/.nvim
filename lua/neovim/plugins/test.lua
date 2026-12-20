-- Run tests from the editor: Go, Pest and PHPUnit.
return {
	"nvim-neotest/neotest",
	dependencies = {
		"nvim-neotest/nvim-nio",
		"nvim-lua/plenary.nvim",
		"antoinemadec/FixCursorHold.nvim",
		"nvim-treesitter/nvim-treesitter",
		{ "fredrikaverpil/neotest-golang", version = "*" },
		"V13Axel/neotest-pest",
		"olimorris/neotest-phpunit",
	},
	config = function()
		require("neotest").setup({
			adapters = {
				require("neotest-golang")({}),
				require("neotest-pest"),
				require("neotest-phpunit"),
			},
			output = { open_on_run = false },
			quickfix = { open = false },
		})
	end,
	keys = {
		{ "<leader>Tn", function() require("neotest").run.run() end, desc = "Run nearest test" },
		{ "<leader>Tf", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Run file" },
		{ "<leader>Ta", function() require("neotest").run.run(vim.uv.cwd()) end, desc = "Run all tests" },
		{ "<leader>Tl", function() require("neotest").run.run_last() end, desc = "Run last" },
		{ "<leader>Td", function() require("neotest").run.run({ strategy = "dap" }) end, desc = "Debug nearest test" },
		{ "<leader>Ts", function() require("neotest").summary.toggle() end, desc = "Summary" },
		{ "<leader>To", function() require("neotest").output.open({ enter = true, auto_close = true }) end, desc = "Output" },
		{ "<leader>TO", function() require("neotest").output_panel.toggle() end, desc = "Output panel" },
		{ "<leader>Tw", function() require("neotest").watch.toggle(vim.fn.expand("%")) end, desc = "Watch file" },
		{ "<leader>TS", function() require("neotest").run.stop() end, desc = "Stop" },
	},
}
