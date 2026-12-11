return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "make",
		},
	},
	config = function()
		local builtin = require "telescope.builtin"

		-- colours: Telescope* groups in colors/dusk.lua
		require("telescope").setup {
			defaults = {
				prompt_prefix = " ❯ ",
				selection_caret = "▍ ",
				entry_prefix = "  ",
				-- rounded corners
				borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
				file_ignore_patterns = {
					"%.git/",
					"node_modules/",
					"dist/",
					"build/",
					"build%-storybook/",
				},
				mappings = {
					i = {
						["<C-a>"] = require("telescope.actions").select_all,
					},
				},
			},
			pickers = {
				find_files = {
					hidden = true,
				},
				live_grep = {
					additional_args = { "--hidden" },
				},
			},
			extensions = {
				fzf = {},
			},
		}

		require("telescope").load_extension "fzf"

		vim.keymap.set("n", "<leader>pf", builtin.find_files)
		vim.keymap.set("n", "<leader>ph", builtin.help_tags)
		-- vim.keymap.set("n", "<leader>pv", builtin.vim_options)
		vim.keymap.set("n", "<leader>pc", function()
			builtin.find_files {
				cwd = vim.fn.stdpath "config",
			}
		end)
		vim.keymap.set("n", "<leader>pg", builtin.live_grep)
	end,
}
