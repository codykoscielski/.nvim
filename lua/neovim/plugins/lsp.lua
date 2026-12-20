-- Language servers, using Neovim's built-in vim.lsp.config / vim.lsp.enable.
-- Mason installs the servers; mason-lspconfig enables every installed server.

-- Servers to install with Mason (lspconfig names)
local servers = {
	"bashls",
	"copilot", -- GitHub Copilot as inline ghost text (Tab to accept)
	"cssls",
	"docker_language_server", -- Dockerfile, Compose and Bake files (works for Podman too)
	"emmet_language_server",
	"gopls",
	"html",
	"intelephense", -- PHP
	"jsonls",
	"laravel_ls", -- Laravel routes/views/config/env completion & navigation
	"lua_ls",
	"tailwindcss",
	"taplo", -- TOML
	"templ",
	"vtsls", -- TypeScript / JavaScript
	"yamlls",
}

-- Formatters, linters and debuggers to install with Mason
local tools = {
	"blade-formatter",
	"delve",
	"gofumpt",
	"goimports",
	"golangci-lint",
	"gomodifytags",
	"gotests",
	"hadolint",
	"iferr",
	"impl",
	"php-debug-adapter",
	"prettierd",
	"shellcheck",
	"shfmt",
	"sql-formatter",
	"stylua",
}

return {
	{
		"mason-org/mason.nvim",
		cmd = "Mason",
		opts = { ui = { border = "rounded" } },
	},

	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		event = "VeryLazy",
		dependencies = { "mason-org/mason.nvim", "mason-org/mason-lspconfig.nvim" },
		opts = { ensure_installed = vim.list_extend(vim.deepcopy(servers), tools), run_on_start = true },
	},

	-- Lua LSP that knows about the Neovim API (replaces neodev)
	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
				{ path = "snacks.nvim", words = { "Snacks" } },
			},
		},
	},

	-- JSON/YAML schemas (composer.json, package.json, GitHub workflows, ...)
	{ "b0o/SchemaStore.nvim", lazy = true, version = false },

	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			"mason-org/mason.nvim",
			"mason-org/mason-lspconfig.nvim",
			"saghen/blink.cmp",
			"b0o/SchemaStore.nvim",
		},
		config = function()
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("user-lsp-attach", { clear = true }),
				callback = function(event)
					local map = function(keys, func, desc, mode)
						vim.keymap.set(mode or "n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc, nowait = true })
					end

					map("gd", function() Snacks.picker.lsp_definitions() end, "Goto definition")
					map("gr", function() Snacks.picker.lsp_references() end, "Goto references")
					map("gI", function() Snacks.picker.lsp_implementations() end, "Goto implementation")
					map("gD", function() Snacks.picker.lsp_declarations() end, "Goto declaration")
					map("<leader>D", function() Snacks.picker.lsp_type_definitions() end, "Type definition")
					map("<leader>ds", function() Snacks.picker.lsp_symbols() end, "Document symbols")
					map("<leader>ws", function() Snacks.picker.lsp_workspace_symbols() end, "Workspace symbols")
					map("<leader>rn", vim.lsp.buf.rename, "Rename")
					map("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "x" })
					map("<leader>cl", vim.lsp.codelens.run, "Run codelens")
					map("K", function() vim.lsp.buf.hover() end, "Hover documentation")
					map("<C-s>", vim.lsp.buf.signature_help, "Signature help", "i")

					local client = vim.lsp.get_client_by_id(event.data.client_id)
					if client and client:supports_method("textDocument/inlayHint", event.buf) then
						vim.lsp.inlay_hint.enable(true, { bufnr = event.buf })
					end
				end,
			})

			-- Copilot ghost text (accept with <Tab>; see completion.lua). Sign in once with :LspCopilotSignIn
			if vim.lsp.inline_completion then
				vim.lsp.inline_completion.enable()
			end

			-- Per-server settings (merged on top of nvim-lspconfig's defaults)
			vim.lsp.config("gopls", {
				settings = {
					gopls = {
						gofumpt = true,
						staticcheck = true,
						usePlaceholders = true,
						completeUnimported = true,
						directoryFilters = { "-.git", "-node_modules", "-vendor" },
						semanticTokens = true,
						codelenses = {
							generate = true,
							test = true,
							tidy = true,
							upgrade_dependency = true,
							vendor = true,
						},
						analyses = { nilness = true, unusedparams = true, unusedwrite = true, useany = true },
						hints = {
							assignVariableTypes = true,
							compositeLiteralFields = true,
							constantValues = true,
							functionTypeParameters = true,
							parameterNames = true,
							rangeVariableTypes = true,
						},
					},
				},
			})

			vim.lsp.config("intelephense", {
				init_options = {
					-- licenceKey = "...", -- optional: unlocks rename, implementations, etc.
					globalStoragePath = vim.fn.stdpath("cache") .. "/intelephense",
				},
				settings = {
					intelephense = {
						files = {
							maxSize = 5000000,
							exclude = { "**/.git/**", "**/node_modules/**", "**/storage/**" },
						},
					},
				},
			})

			vim.lsp.config("html", { filetypes = { "html", "blade", "templ" } })
			vim.lsp.config("emmet_language_server", {
				filetypes = { "html", "blade", "templ", "css", "javascriptreact", "typescriptreact", "vue" },
			})
			vim.lsp.config("tailwindcss", {
				filetypes = { "html", "blade", "php", "templ", "css", "javascript", "typescript", "javascriptreact", "typescriptreact", "vue" },
				settings = {
					tailwindCSS = {
						includeLanguages = { blade = "html", templ = "html" },
					},
				},
			})

			vim.lsp.config("jsonls", {
				settings = {
					json = {
						schemas = require("schemastore").json.schemas(),
						validate = { enable = true },
					},
				},
			})

			vim.lsp.config("yamlls", {
				settings = {
					yaml = {
						schemaStore = { enable = false, url = "" }, -- use SchemaStore.nvim instead
						schemas = require("schemastore").yaml.schemas(),
						keyOrdering = false,
					},
				},
			})

			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						completion = { callSnippet = "Replace" },
						hint = { enable = true },
					},
				},
			})

			-- enable every server Mason has installed (installs are handled by mason-tool-installer)
			require("mason-lspconfig").setup({ automatic_enable = true })
		end,
	},
}
