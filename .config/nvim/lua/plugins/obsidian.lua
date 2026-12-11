-- Notes. Two vaults: ~/vaults/personal and ~/vaults/work.
-- The work vault has one folder per client, and each folder is its own
-- workspace, so search / quick switch / new notes stay inside that client.
-- Add a client by adding a name here; its folder is created on startup.
local clients = {
	"The Crown Estate",
	"WPP",
	"Grainger",
	"Iceland",
}

local vaults = vim.fn.expand "~/vaults"
local work = vaults .. "/work"

local function workspaces()
	local list = {}

	-- Client workspaces go before "work": the first workspace containing a
	-- buffer wins, and "work" contains all of them.
	for _, client in ipairs(clients) do
		local path = work .. "/" .. client
		vim.fn.mkdir(path, "p")
		list[#list + 1] = {
			name = client,
			path = path,
			-- treat the client folder as the root, not the whole work vault
			strict = true,
		}
	end

	list[#list + 1] = { name = "work", path = work }
	list[#list + 1] = { name = "personal", path = vaults .. "/personal" }

	return list
end

return {
	"obsidian-nvim/obsidian.nvim",
	version = "*",
	dependencies = { "nvim-lua/plenary.nvim" },
	ft = "markdown",
	cmd = "Obsidian",
	keys = {
		-- command menu: workspace, new, search, today, ...
		{ "<leader>o", "<cmd>Obsidian<CR>", desc = "Obsidian: menu" },
	},
	config = function()
		require("obsidian").setup {
			legacy_commands = false,
			workspaces = workspaces(),
			-- file names from the title ("Kickoff call" -> kickoff-call.md)
			note_id_func = require("obsidian.builtin").title_id,
			daily_notes = {
				folder = "daily",
			},
			ui = {
				-- conceallevel is set per note below, not globally
				ignore_conceal_warn = true,
			},
			callbacks = {
				enter_note = function()
					-- needed for the checkbox / link rendering
					vim.opt_local.conceallevel = 2
				end,
			},
		}
	end,
}
