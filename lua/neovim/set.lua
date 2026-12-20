vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.g.have_nerd_font = true

local opt = vim.opt

opt.nu = true
opt.relativenumber = true

opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true

opt.smartindent = true
opt.autoindent = true

opt.swapfile = false
opt.backup = false
opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
opt.undofile = true

opt.hlsearch = true
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split" -- live preview of :s substitutions

opt.termguicolors = true
opt.conceallevel = 2
opt.concealcursor = "nc"

opt.scrolloff = 8
opt.signcolumn = "yes"
opt.statuscolumn = "%l %=%r│%s"
opt.cursorline = true
opt.splitright = true
opt.splitbelow = true
opt.showmode = false -- lualine shows the mode
opt.winborder = "rounded" -- borders on all floating windows (hover, signature, etc.)

opt.mousemodel = "popup_setpos"

opt.updatetime = 250
opt.timeoutlen = 400

-- schedule so a slow clipboard provider doesn't delay startup
vim.schedule(function()
	opt.clipboard = "unnamedplus"
end)

opt.colorcolumn = "80"

opt.spell = true
opt.spelllang = "en_us"
opt.spelloptions = "camel" -- don't flag camelCase identifiers

vim.diagnostic.config({
	severity_sort = true,
	underline = true,
	update_in_insert = false,
	virtual_text = { spacing = 2, source = "if_many" },
	float = { source = true },
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = " ",
			[vim.diagnostic.severity.WARN] = " ",
			[vim.diagnostic.severity.INFO] = " ",
			[vim.diagnostic.severity.HINT] = "󰌵 ",
		},
	},
})

-- Filetypes that Neovim doesn't detect the way the language servers expect
vim.filetype.add({
	extension = {
		templ = "templ",
		http = "http",
	},
	filename = {
		["Containerfile"] = "dockerfile",
		["compose.yaml"] = "yaml.docker-compose",
		["compose.yml"] = "yaml.docker-compose",
		["docker-compose.yaml"] = "yaml.docker-compose",
		["docker-compose.yml"] = "yaml.docker-compose",
		["podman-compose.yaml"] = "yaml.docker-compose",
		["podman-compose.yml"] = "yaml.docker-compose",
		["docker-bake.hcl"] = "hcl.docker-bake",
		["docker-bake.override.hcl"] = "hcl.docker-bake",
	},
	pattern = {
		[".*%.blade%.php"] = "blade",
		["compose%..*%.ya?ml"] = "yaml.docker-compose",
		["docker%-compose%..*%.ya?ml"] = "yaml.docker-compose",
		["Containerfile%..*"] = "dockerfile",
		["Dockerfile%..*"] = "dockerfile",
		["%.env%..*"] = "sh",
	},
})
