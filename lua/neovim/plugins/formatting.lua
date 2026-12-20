-- conform.nvim formats on save; nvim-lint runs linters on save.
-- Toggle format-on-save with :FormatToggle (or :FormatToggle! for the current buffer only).
return {
	{
		"stevearc/conform.nvim",
		event = "BufWritePre",
		cmd = "ConformInfo",
		opts = {
			notify_on_error = true,
			formatters_by_ft = {
				lua = { "stylua" },
				go = { "goimports", "gofumpt" },
				-- pint from vendor/bin/pint when the project has it, else php-cs-fixer
				php = { "pint", "php_cs_fixer", stop_after_first = true },
				blade = { "blade-formatter" },
				templ = { "templ" },
				javascript = { "prettierd", "prettier", stop_after_first = true },
				typescript = { "prettierd", "prettier", stop_after_first = true },
				vue = { "prettierd", "prettier", stop_after_first = true },
				css = { "prettierd", "prettier", stop_after_first = true },
				html = { "prettierd", "prettier", stop_after_first = true },
				json = { "prettierd", "prettier", stop_after_first = true },
				jsonc = { "prettierd", "prettier", stop_after_first = true },
				yaml = { "prettierd", "prettier", stop_after_first = true },
				["yaml.docker-compose"] = { "prettierd", "prettier", stop_after_first = true },
				markdown = { "prettierd", "prettier", stop_after_first = true },
				sh = { "shfmt" },
				bash = { "shfmt" },
				sql = { "sql_formatter" },
				mysql = { "sql_formatter" },
				toml = { "taplo" },
			},
			format_on_save = function(bufnr)
				if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
					return
				end
				return { timeout_ms = 1500, lsp_format = "fallback" }
			end,
		},
		init = function()
			vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
			vim.api.nvim_create_user_command("FormatToggle", function(args)
				if args.bang then
					vim.b.disable_autoformat = not vim.b.disable_autoformat
					vim.notify("Format on save (buffer): " .. (vim.b.disable_autoformat and "off" or "on"))
				else
					vim.g.disable_autoformat = not vim.g.disable_autoformat
					vim.notify("Format on save: " .. (vim.g.disable_autoformat and "off" or "on"))
				end
			end, { desc = "Toggle format on save", bang = true })
			vim.keymap.set("n", "<leader>tf", "<cmd>FormatToggle<cr>", { desc = "Toggle format on save" })
		end,
	},

	{
		"mfussenegger/nvim-lint",
		event = { "BufReadPost", "BufWritePost" },
		config = function()
			local lint = require("lint")
			lint.linters_by_ft = {
				go = { "golangcilint" },
				dockerfile = { "hadolint" },
				php = { "phpstan" },
			}

			-- Use the project's vendor/bin/phpstan when it exists
			lint.linters.phpstan.cmd = function()
				local local_bin = vim.fs.find("vendor/bin/phpstan", { upward = true, path = vim.fn.expand("%:p:h") })[1]
				return local_bin or "phpstan"
			end

			vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
				group = vim.api.nvim_create_augroup("user-lint", { clear = true }),
				callback = function()
					if not vim.bo.modifiable then
						return
					end
					-- only run linters that are actually installed
					local names = vim.tbl_filter(function(name)
						local linter = lint.linters[name]
						local cmd = type(linter) == "table" and linter.cmd or nil
						if type(cmd) == "function" then
							cmd = cmd()
						end
						return cmd ~= nil and vim.fn.executable(cmd) == 1
					end, lint._resolve_linter_by_ft(vim.bo.filetype))
					lint.try_lint(names)
				end,
			})
		end,
	},
}
