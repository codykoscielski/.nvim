local group = vim.api.nvim_create_augroup("neovim-user", { clear = true })

-- Flash the yanked region
vim.api.nvim_create_autocmd("TextYankPost", {
	group = group,
	callback = function()
		vim.hl.on_yank()
	end,
})

-- Go uses tabs
vim.api.nvim_create_autocmd("FileType", {
	group = group,
	pattern = { "go", "gomod", "gowork", "make" },
	callback = function()
		vim.opt_local.expandtab = false
	end,
})

-- 2-space indents for web/config files
vim.api.nvim_create_autocmd("FileType", {
	group = group,
	pattern = { "lua", "json", "jsonc", "yaml", "yaml.docker-compose", "javascript", "typescript", "vue", "css", "html" },
	callback = function()
		vim.opt_local.shiftwidth = 2
		vim.opt_local.tabstop = 2
		vim.opt_local.softtabstop = 2
	end,
})

-- No spell checking in terminals and UI buffers
vim.api.nvim_create_autocmd("TermOpen", {
	group = group,
	callback = function()
		vim.opt_local.spell = false
	end,
})
vim.api.nvim_create_autocmd("FileType", {
	group = group,
	pattern = { "snacks_*", "neo-tree", "lazy", "mason", "qf", "help", "checkhealth", "dbui", "dbout", "trouble" },
	callback = function()
		vim.opt_local.spell = false
	end,
})

-- Return to the last cursor position when reopening a file
vim.api.nvim_create_autocmd("BufReadPost", {
	group = group,
	callback = function(ev)
		local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
		local lines = vim.api.nvim_buf_line_count(ev.buf)
		if mark[1] > 0 and mark[1] <= lines and vim.bo[ev.buf].filetype ~= "gitcommit" then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})
