return {
	{ "nvim-tree/nvim-web-devicons", lazy = true },

	{
		"nvim-lualine/lualine.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			options = {
				theme = "rose-pine",
				globalstatus = true,
				disabled_filetypes = { statusline = { "snacks_dashboard" } },
			},
			sections = {
				lualine_b = { "branch", "diff", "diagnostics" },
				lualine_c = { { "filename", path = 1 } },
				lualine_x = {
					{
						-- active language servers
						function()
							local names = {}
							for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
								table.insert(names, c.name)
							end
							return table.concat(names, " ")
						end,
						icon = " ",
						cond = function()
							return #vim.lsp.get_clients({ bufnr = 0 }) > 0
						end,
					},
					"filetype",
				},
			},
			extensions = { "neo-tree", "lazy", "mason", "trouble", "nvim-dap-ui", "fugitive" },
		},
	},

	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "helix",
			spec = {
				{ "<leader>b", group = "buffer" },
				{ "<leader>c", group = "code" },
				{ "<leader>d", group = "debug" },
				{ "<leader>f", group = "find" },
				{ "<leader>g", group = "git" },
				{ "<leader>G", group = "go" },
				{ "<leader>l", group = "laravel" },
				{ "<leader>o", group = "open" },
				{ "<leader>R", group = "http (kulala)" },
				{ "<leader>t", group = "toggle" },
				{ "<leader>T", group = "test" },
				{ "<leader>w", group = "workspace" },
				{ "<leader>x", group = "trouble" },
			},
		},
		keys = {
			{ "<leader>?", function() require("which-key").show({ global = false }) end, desc = "Buffer keymaps" },
		},
	},

	{
		"j-hui/fidget.nvim", -- LSP progress in the corner
		event = "LspAttach",
		opts = {},
	},
}
