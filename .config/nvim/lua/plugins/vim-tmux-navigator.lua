-- ctrl+h/j/k/l moves between vim splits and the surrounding multiplexer panes.
--
-- In tmux: christoomey/vim-tmux-navigator does the work.
-- In cmux (no tmux): cmux binds ctrl+h/j/k/l to its own pane focus, and has no
-- "is this pane running vim?" check. So nvim tells cmux when it has focus by
-- applying a settings preset from ~/.config/cmux/cmux.json:
--   nav-nvim  cmux leaves ctrl+h/j/k/l alone in full-screen apps (nvim gets them)
--   nav-cmux  cmux handles ctrl+h/j/k/l itself (shells, Claude Code, ...)
-- At the edge of the vim layout, nvim asks cmux to focus the neighbouring pane.

local in_cmux = vim.env.CMUX_SURFACE_ID ~= nil and vim.env.TMUX == nil and vim.fn.executable("cmux") == 1

local function cmux_setup()
	local surface = vim.env.CMUX_SURFACE_ID
	local mode -- last preset applied by this nvim

	local function set_mode(name, sync)
		if mode == name then
			return
		end
		mode = name
		local job = vim.system({ "cmux", "config", "preset", name }, { text = true })
		if sync then
			job:wait(500)
		end
	end

	local function panes()
		local res = vim.system({ "cmux", "rpc", "pane.list", "{}" }, { text = true }):wait(500)
		if res.code ~= 0 then
			return nil
		end
		local ok, data = pcall(vim.json.decode, res.stdout)
		if not ok or type(data) ~= "table" or type(data.panes) ~= "table" then
			return nil
		end
		local me
		for _, p in ipairs(data.panes) do
			if vim.tbl_contains(p.surface_ids or {}, surface) then
				me = p
			end
		end
		return data.panes, me
	end

	-- The closest pane in the given direction that overlaps ours on the other axis.
	local function neighbour(dir)
		local list, me = panes()
		if not me then
			return nil
		end
		local a = me.pixel_frame
		local horizontal = dir == "h" or dir == "l"
		local best, best_gap, best_overlap
		for _, p in ipairs(list) do
			local b = p.pixel_frame
			if p ~= me and b then
				local gap, overlap
				if horizontal then
					gap = dir == "h" and a.x - (b.x + b.width) or b.x - (a.x + a.width)
					overlap = math.min(a.y + a.height, b.y + b.height) - math.max(a.y, b.y)
				else
					gap = dir == "k" and a.y - (b.y + b.height) or b.y - (a.y + a.height)
					overlap = math.min(a.x + a.width, b.x + b.width) - math.max(a.x, b.x)
				end
				if gap > -4 and overlap > 0 then
					if not best or gap < best_gap - 4 or (math.abs(gap - best_gap) <= 4 and overlap > best_overlap) then
						best, best_gap, best_overlap = p, gap, overlap
					end
				end
			end
		end
		return best
	end

	local function navigate(dir)
		if vim.fn.winnr() ~= vim.fn.winnr(dir) then
			vim.cmd.wincmd(dir)
			return
		end
		local target = neighbour(dir)
		if target then
			-- hand ctrl+h/j/k/l back to cmux before focus leaves
			set_mode("nav-cmux", true)
			vim.system({ "cmux", "focus-pane", "--pane", target.id })
		end
	end

	for _, dir in ipairs({ "h", "j", "k", "l" }) do
		vim.keymap.set("n", "<C-" .. dir .. ">", function()
			navigate(dir)
		end, { silent = true, desc = "Navigate " .. dir .. " (vim split or cmux pane)" })
	end

	local group = vim.api.nvim_create_augroup("cmux_navigator", { clear = true })
	vim.api.nvim_create_autocmd({ "FocusGained", "VimResume" }, {
		group = group,
		callback = function()
			set_mode("nav-nvim")
		end,
	})
	vim.api.nvim_create_autocmd({ "FocusLost", "VimSuspend" }, {
		group = group,
		callback = function()
			set_mode("nav-cmux")
		end,
	})
	vim.api.nvim_create_autocmd("VimLeavePre", {
		group = group,
		callback = function()
			set_mode("nav-cmux", true)
		end,
	})
	vim.api.nvim_create_autocmd("VimEnter", {
		group = group,
		callback = function()
			-- nvim may be starting in a pane that isn't focused (session restore)
			local _, me = panes()
			if me == nil or me.focused then
				set_mode("nav-nvim")
			end
		end,
	})
end

return {
	"christoomey/vim-tmux-navigator",
	lazy = false,
	cmd = {
		"TmuxNavigateLeft",
		"TmuxNavigateDown",
		"TmuxNavigateUp",
		"TmuxNavigateRight",
		"TmuxNavigatePrevious",
	},
	init = function()
		if in_cmux then
			-- keep the plugin from mapping ctrl+h/j/k/l over ours
			vim.g.tmux_navigator_no_mappings = 1
			cmux_setup()
		end
	end,
	keys = in_cmux and {} or {
		{ "<c-h>", "<cmd><C-U>TmuxNavigateLeft<cr>" },
		{ "<c-j>", "<cmd><C-U>TmuxNavigateDown<cr>" },
		{ "<c-k>", "<cmd><C-U>TmuxNavigateUp<cr>" },
		{ "<c-l>", "<cmd><C-U>TmuxNavigateRight<cr>" },
		{ "<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>" },
	},
}
