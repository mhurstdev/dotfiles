-- Global typescript lives under whichever nvm node version it was installed
-- with, which is not necessarily the active one, so find it explicitly.
local function global_tsserver()
	local found = vim.fn.glob("~/.nvm/versions/node/*/lib/node_modules/typescript/lib/tsserver.js", true, true)
	return found[#found]
end

return {
	"pmizio/typescript-tools.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"neovim/nvim-lspconfig",
	},
	config = function()
		require("typescript-tools").setup({
			settings = {
				tsserver_path = global_tsserver(),
				jsx_close_tag = {
					enable = true,
					filetypes = {
						"javascriptreact",
						"typescriptreact",
					},
				},
			},
		})
	end,
}
