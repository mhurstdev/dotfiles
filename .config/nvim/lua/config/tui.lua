-- Full-screen-ish floating terminal for TUI apps (lazygit, lazydocker).
-- The float closes itself when the program exits.

-- Directory of the current buffer, falling back to nvim's cwd.
local function buf_dir()
	local name = vim.api.nvim_buf_get_name(0)
	if vim.bo.filetype == "oil" then
		name = require("oil").get_current_dir() or ""
	elseif name ~= "" then
		name = vim.fs.dirname(name)
	end
	if name ~= "" and vim.fn.isdirectory(name) == 1 then
		return name
	end
	return vim.fn.getcwd()
end

local function open(cmd, cwd)
	if vim.fn.executable(cmd) == 0 then
		vim.notify(cmd .. " is not installed", vim.log.levels.ERROR)
		return
	end

	local width = math.floor(vim.o.columns * 0.9)
	local height = math.floor(vim.o.lines * 0.9)
	local buf = vim.api.nvim_create_buf(false, true)
	local win = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = width,
		height = height,
		col = math.floor((vim.o.columns - width) / 2),
		row = math.floor((vim.o.lines - height) / 2) - 1,
		style = "minimal",
		border = "rounded",
	})
	vim.wo[win].winblend = 0

	vim.fn.jobstart({ cmd }, {
		term = true,
		cwd = cwd,
		on_exit = function()
			if vim.api.nvim_win_is_valid(win) then
				vim.api.nvim_win_close(win, true)
			end
			if vim.api.nvim_buf_is_valid(buf) then
				vim.api.nvim_buf_delete(buf, { force = true })
			end
			-- pick up anything the TUI changed on disk (checkouts, resets, ...)
			vim.cmd.checktime()
		end,
	})
	vim.cmd.startinsert()
end

vim.keymap.set("n", "<leader>lg", function()
	open("lazygit", buf_dir())
end, { desc = "lazygit" })

vim.keymap.set("n", "<leader>ld", function()
	open("lazydocker", buf_dir())
end, { desc = "lazydocker" })
