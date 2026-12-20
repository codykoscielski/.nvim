-- Go helpers: struct tags, if err != nil, interface stubs, test generation.
-- Uses gomodifytags / iferr / impl / gotests installed by Mason.
return {
	"olexsmir/gopher.nvim",
	ft = { "go", "gomod" },
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	opts = {},
	keys = {
		{ "<leader>Gj", "<cmd>GoTagAdd json<cr>", desc = "Add json struct tags", ft = "go" },
		{ "<leader>Gy", "<cmd>GoTagAdd yaml<cr>", desc = "Add yaml struct tags", ft = "go" },
		{ "<leader>Gd", "<cmd>GoTagAdd db<cr>", desc = "Add db struct tags", ft = "go" },
		{ "<leader>Gr", "<cmd>GoTagRm json<cr>", desc = "Remove json struct tags", ft = "go" },
		{ "<leader>Ge", "<cmd>GoIfErr<cr>", desc = "Insert if err != nil", ft = "go" },
		{ "<leader>Gi", ":GoImpl ", desc = "Implement interface", ft = "go" },
		{ "<leader>Gt", "<cmd>GoTestAdd<cr>", desc = "Generate test for func", ft = "go" },
		{ "<leader>GT", "<cmd>GoTestsAll<cr>", desc = "Generate tests for file", ft = "go" },
		{ "<leader>Gm", "<cmd>GoMod tidy<cr>", desc = "go mod tidy", ft = { "go", "gomod" } },
	},
}
