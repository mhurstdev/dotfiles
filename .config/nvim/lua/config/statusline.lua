-- The blue bar: mode, git branch, full path ... diagnostics, filetype, position.
-- Colours come from StatusLine / DuskStatusMode in colors/dusk.lua.

local M = {}

local modes = {
	n = "Normal",
	no = "Pending",
	i = "Insert",
	ic = "Insert",
	v = "Visual",
	V = "V-Line",
	["\22"] = "V-Block",
	s = "Select",
	S = "S-Line",
	["\19"] = "S-Block",
	R = "Replace",
	Rv = "V-Replace",
	c = "Command",
	r = "Prompt",
	["!"] = "Shell",
	t = "Terminal",
	nt = "Normal",
}

local branch_icon = "\u{e0a0}"

-- Directory a buffer lives in, or the cwd for terminals and unnamed buffers.
local function buf_dir(buf)
	local name = vim.api.nvim_buf_get_name(buf)
	name = name:gsub("^oil://", "")
	if name == "" or vim.bo[buf].buftype == "terminal" or name:match "^%w+://" then
		return vim.fn.getcwd()
	end
	return vim.fs.dirname(name)
end

-- Branch name read straight from .git/HEAD, so no plugin or process is needed.
local function read_branch(dir)
	local git = vim.fs.find(".git", { upward = true, path = dir })[1]
	if not git then
		return ""
	end
	local stat = vim.uv.fs_stat(git)
	if stat and stat.type == "file" then
		-- worktree or submodule: .git is a file pointing at the real git dir
		local f = io.open(git)
		local line = f and f:read "*l" or ""
		if f then
			f:close()
		end
		local target = line:match "^gitdir: (.+)$"
		if not target then
			return ""
		end
		git = vim.fs.normalize(target:match "^/" and target or (vim.fs.dirname(git) .. "/" .. target))
	end
	local f = io.open(git .. "/HEAD")
	if not f then
		return ""
	end
	local head = f:read "*l" or ""
	f:close()
	return head:match "^ref: refs/heads/(.+)$" or head:sub(1, 7)
end

local function update_branch(buf)
	if vim.api.nvim_buf_is_valid(buf) then
		vim.b[buf].dusk_branch = read_branch(buf_dir(buf))
	end
end

local function escape(text)
	return (text:gsub("%%", "%%%%"))
end

local function path(buf)
	local name = vim.api.nvim_buf_get_name(buf)
	if name == "" then
		return "[No Name]"
	end
	if vim.bo[buf].buftype == "terminal" then
		return "terminal"
	end
	name = name:gsub("^oil://", "")
	return escape(vim.fn.fnamemodify(name, ":~"))
end

local function diagnostics(buf)
	local count = vim.diagnostic.count(buf)
	local sev = vim.diagnostic.severity
	local parts = {}
	for _, item in ipairs { { sev.ERROR, "E" }, { sev.WARN, "W" }, { sev.INFO, "I" }, { sev.HINT, "H" } } do
		local n = count[item[1]]
		if n and n > 0 then
			parts[#parts + 1] = item[2] .. n
		end
	end
	return table.concat(parts, " ")
end

function M.render()
	local win = vim.g.statusline_winid or vim.api.nvim_get_current_win()
	local buf = vim.api.nvim_win_get_buf(win)

	local mode = vim.api.nvim_get_mode().mode
	local mode_name = modes[mode] or modes[mode:sub(1, 1)] or mode

	local left = { "%#DuskStatusMode# " .. mode_name .. " %#StatusLine#" }
	local branch = vim.b[buf].dusk_branch
	if branch and branch ~= "" then
		left[#left + 1] = branch_icon .. " " .. escape(branch)
	end
	left[#left + 1] = "%<" .. path(buf) .. "%( %m%r%)"

	local right = {}
	local diag = diagnostics(buf)
	if diag ~= "" then
		right[#right + 1] = diag
	end
	local ft = vim.bo[buf].filetype
	if ft ~= "" then
		right[#right + 1] = ft
	end
	right[#right + 1] = "%l:%c "

	return table.concat(left, "  ") .. "%=" .. table.concat(right, "  ")
end

local group = vim.api.nvim_create_augroup("dusk_statusline", { clear = true })

vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "FocusGained", "DirChanged" }, {
	group = group,
	callback = function(args)
		update_branch(args.buf)
	end,
})

vim.api.nvim_create_autocmd("DiagnosticChanged", {
	group = group,
	callback = function()
		vim.cmd.redrawstatus()
	end,
})

vim.o.laststatus = 3 -- one bar for the whole editor
vim.o.showmode = false -- the bar already shows it
vim.o.statusline = "%!v:lua.require'config.statusline'.render()"

return M
