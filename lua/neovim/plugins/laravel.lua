-- laravel.nvim: artisan/routes/make pickers, Laravel-aware gf, completion for
-- views/routes/config/env/model columns, tinker, Artisan Hub (serve, vite, pail...).
-- Works with local PHP, Sail or Docker: pick per project with
--   :lua Laravel.commands.run("env:configure")
-- Health check: :checkhealth laravel
return {
	"adalessa/laravel.nvim",
	dependencies = {
		"MunifTanjim/nui.nvim",
		"nvim-lua/plenary.nvim",
		"nvim-neotest/nvim-nio",
		"folke/snacks.nvim",
		"saghen/blink.cmp", -- load blink first so the completion source registers itself
	},
	ft = { "php", "blade" },
	event = { "BufEnter composer.json" },
	keys = {
		{ "<leader>ll", function() Laravel.pickers.laravel() end, desc = "Laravel picker" },
		{ "<leader>la", function() Laravel.pickers.artisan() end, desc = "Artisan" },
		{ "<leader>lr", function() Laravel.pickers.routes() end, desc = "Routes" },
		{ "<leader>lm", function() Laravel.pickers.make() end, desc = "Make" },
		{ "<leader>lc", function() Laravel.pickers.commands() end, desc = "Custom commands" },
		{ "<leader>lo", function() Laravel.pickers.resources() end, desc = "Resources" },
		{ "<leader>lh", function() Laravel.run("artisan docs") end, desc = "Laravel docs" },
		{ "<leader>lt", function() Laravel.commands.run("actions") end, desc = "Code actions" },
		{ "<leader>lu", function() Laravel.commands.run("hub") end, desc = "Artisan Hub" },
		{ "<leader>lp", function() Laravel.commands.run("command_center") end, desc = "Command center" },
		{ "<leader>le", function() Laravel.commands.run("env:configure") end, desc = "Configure environment (local/Sail/Docker)" },
		{ "<leader>lv", function() Laravel.commands.run("view:finder") end, desc = "View finder" },
		{
			"gf",
			function()
				if Laravel.app("gf").cursorOnResource() then
					return "<cmd>lua Laravel.commands.run('gf')<cr>"
				end
				return "gf"
			end,
			expr = true,
			noremap = true,
			desc = "Laravel: go to resource",
			ft = { "php", "blade" },
		},
	},
	opts = {
		features = {
			pickers = { provider = "snacks" },
		},
	},
}
