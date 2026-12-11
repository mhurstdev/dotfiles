-- Claude Code in a floating terminal, sized and styled like the oil float
-- (see plugins/oil.lua; colours come from the float highlights in autocmds.lua).
--
--   <leader>cc      toggle the float (normal mode)
--   <C-\><C-\>      hide it from inside the terminal
--
-- Hiding keeps the session running; it is only restarted once claude exits.

local padding = 10 -- matches oil's float.padding

local buf, win

local function layout()
	local cols = vim.o.columns
	local lines = vim.o.lines - vim.o.cmdheight
	-- 2 for the border; fall back to a thin margin in small terminals
	local width = math.max(cols - 2 * padding - 2, math.min(cols - 4, 40))
	local height = math.max(lines - 2 * padding - 2, math.min(lines - 4, 10))
	return {
		relative = "editor",
		width = width,
		height = height,
		col = math.floor((cols - width - 2) / 2),
		row = math.floor((lines - height - 2) / 2),
		style = "minimal",
		border = "rounded",
		title = " Claude Code ",
		title_pos = "center",
	}
end

local function is_open()
	return win ~= nil and vim.api.nvim_win_is_valid(win)
end

local function hide()
	if is_open() then
		vim.api.nvim_win_hide(win)
	end
	win = nil
end

local function show()
	local fresh = not (buf and vim.api.nvim_buf_is_valid(buf))
	if fresh then
		buf = vim.api.nvim_create_buf(false, true)
		vim.bo[buf].bufhidden = "hide"
	end

	win = vim.api.nvim_open_win(buf, true, layout())
	vim.wo[win].winblend = 0

	if fresh then
		local term_buf = buf
		vim.fn.jobstart({ "claude" }, {
			term = true,
			cwd = vim.fn.getcwd(),
			on_exit = function()
				vim.schedule(function()
					if vim.api.nvim_buf_is_valid(term_buf) then
						vim.api.nvim_buf_delete(term_buf, { force = true })
					end
					if buf == term_buf then
						buf, win = nil, nil
					end
				end)
			end,
		})

		vim.keymap.set("t", "<C-\\><C-\\>", hide, { buffer = buf, desc = "Hide Claude Code" })
		vim.keymap.set("n", "q", hide, { buffer = buf, desc = "Hide Claude Code" })

		-- like oil's float: moving to another window dismisses it
		vim.api.nvim_create_autocmd("WinLeave", {
			buffer = buf,
			callback = function()
				vim.schedule(function()
					if is_open() and vim.api.nvim_get_current_win() ~= win then
						hide()
					end
				end)
			end,
		})
	end

	vim.cmd.startinsert()
end

local function toggle()
	if is_open() then
		hide()
	elseif vim.fn.executable("claude") == 1 then
		show()
	else
		vim.notify("claude is not on $PATH", vim.log.levels.ERROR)
	end
end

vim.api.nvim_create_autocmd("VimResized", {
	group = vim.api.nvim_create_augroup("claude_float", { clear = true }),
	callback = function()
		if is_open() then
			vim.api.nvim_win_set_config(win, layout())
		end
	end,
})

vim.api.nvim_create_user_command("Claude", toggle, { desc = "Toggle Claude Code float" })
vim.keymap.set("n", "<leader>cc", toggle, { desc = "Toggle Claude Code float" })
