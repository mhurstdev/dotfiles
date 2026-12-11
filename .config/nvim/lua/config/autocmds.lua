vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank { timeout = 50 }
	end,
})

-- No diagnostic underlines while typing; they come back on leaving insert mode.
local diag_underline = vim.api.nvim_create_augroup("diag_underline", { clear = true })
vim.api.nvim_create_autocmd("InsertEnter", {
	group = diag_underline,
	callback = function()
		vim.diagnostic.config { underline = false }
	end,
})
vim.api.nvim_create_autocmd("InsertLeave", {
	group = diag_underline,
	callback = function()
		vim.diagnostic.config { underline = true }
	end,
})
