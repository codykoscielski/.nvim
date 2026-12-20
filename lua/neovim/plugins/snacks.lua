-- snacks.nvim: dashboard, fuzzy picker, lazygit, terminal, notifications and more.
-- Replaces alpha-nvim, telescope and telescope-ui-select.
local logo = [[
              ___           ___                       ___
             /\__\         /\__\          ___        /\__\
            /::|  |       /:/  /         /\  \      /::|  |
           /:|:|  |      /:/  /          \:\  \    /:|:|  |
          /:/|:|  |__   /:/__/  ___      /::\__\  /:/|:|__|__
         /:/ |:| /\__\  |:|  | /\__\  __/:/\/__/ /:/ |::::\__\
         \/__|:|/:/  /  |:|  |/:/::/ /\/:/  /    \/__/~~/:/  /
             |:/:/  /   |:|__/:/::/  \::/__/           /:/  /
             |::/  /     \::::/::/    \:\__\          /:/  /
             /:/  /       _____ /      \/__/         /:/  /
             \/__/                                   \/__/
]]

return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	---@type snacks.Config
	opts = {
		bigfile = { enabled = true },
		dashboard = {
			enabled = true,
			preset = {
				header = logo,
				keys = {
					{ icon = " ", key = "f", desc = "Find file", action = ":lua Snacks.picker.files()" },
					{ icon = " ", key = "n", desc = "New file", action = ":ene | startinsert" },
					{ icon = " ", key = "r", desc = "Recent files", action = ":lua Snacks.picker.recent()" },
					{ icon = " ", key = "g", desc = "Find text", action = ":lua Snacks.picker.grep()" },
					{ icon = " ", key = "c", desc = "Config", action = ":lua Snacks.picker.files({ cwd = vim.fn.stdpath('config') })" },
					{ icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
					{ icon = " ", key = "m", desc = "Mason", action = ":Mason" },
					{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
				},
			},
			sections = {
				{ section = "header" },
				{ section = "keys", gap = 1, padding = 1 },
				{ section = "startup" },
			},
		},
		explorer = { enabled = false }, -- using neo-tree
		indent = { enabled = true },
		input = { enabled = true },
		notifier = { enabled = true, timeout = 3000 },
		picker = {
			enabled = true,
			ui_select = true, -- vim.ui.select uses the picker (code actions, etc.)
			sources = {
				files = { hidden = true },
				grep = { hidden = true },
			},
		},
		quickfile = { enabled = true },
		scope = { enabled = true },
		statuscolumn = { enabled = false }, -- keep the custom statuscolumn in set.lua
		words = { enabled = true }, -- highlight + jump between LSP references
		lazygit = { enabled = true },
		terminal = { enabled = true },
	},
	keys = {
		-- Find (same keys you had with telescope)
		{ "<leader>ff", function() Snacks.picker.files() end, desc = "Find files" },
		{ "<leader>fg", function() Snacks.picker.grep() end, desc = "Grep" },
		{ "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
		{ "<leader>fh", function() Snacks.picker.help() end, desc = "Help tags" },
		{ "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent files" },
		{ "<leader>fw", function() Snacks.picker.grep_word() end, desc = "Grep word / selection", mode = { "n", "x" } },
		{ "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
		{ "<leader>fd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
		{ "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Config files" },
		{ "<leader>fp", function() Snacks.picker.projects() end, desc = "Projects" },
		{ "<leader>ft", function() require("todo-comments"); Snacks.picker.todo_comments() end, desc = "TODOs" },
		{ "<leader>f/", function() Snacks.picker.lines() end, desc = "Search buffer lines" },
		{ "<leader><space>", function() Snacks.picker.smart() end, desc = "Smart find" },
		{ "<leader>fR", function() Snacks.picker.resume() end, desc = "Resume last picker" },

		-- Git
		{ "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
		{ "<leader>gl", function() Snacks.lazygit.log_file() end, desc = "Lazygit file history" },
		{ "<leader>gB", function() Snacks.gitbrowse() end, desc = "Open in browser", mode = { "n", "v" } },
		{ "<leader>gf", function() Snacks.picker.git_status() end, desc = "Git changed files" },

		-- Open things
		{ "<leader>od", function() Snacks.terminal("lazydocker") end, desc = "Lazydocker (docker/podman)" },
		{ "<leader>ot", function() Snacks.terminal() end, desc = "Terminal" },
		{ "<C-/>", function() Snacks.terminal() end, desc = "Toggle terminal", mode = { "n", "t" } },
		{ "<leader>on", function() Snacks.picker.notifications() end, desc = "Notification history" },

		-- Misc
		{ "]]", function() Snacks.words.jump(vim.v.count1) end, desc = "Next reference", mode = { "n", "t" } },
		{ "[[", function() Snacks.words.jump(-vim.v.count1) end, desc = "Prev reference", mode = { "n", "t" } },
		{ "<leader>bd", function() Snacks.bufdelete() end, desc = "Delete buffer" },
		{ "<leader>z", function() Snacks.zen() end, desc = "Zen mode" },
	},
	init = function()
		vim.api.nvim_create_autocmd("User", {
			pattern = "VeryLazy",
			callback = function()
				-- toggles, shown in which-key under <leader>t
				Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>ts")
				Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>tw")
				Snacks.toggle.option("relativenumber", { name = "Relative number" }):map("<leader>tr")
				Snacks.toggle.diagnostics():map("<leader>td")
				Snacks.toggle.inlay_hints():map("<leader>th")
				Snacks.toggle.indent():map("<leader>ti")
			end,
		})
	end,
}
