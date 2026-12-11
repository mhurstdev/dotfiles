vim.opt.guicursor = "n-v-c:block,i-ci-ve:ver25"
vim.opt.cursorline = true
vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.swapfile = false
vim.opt.expandtab = false
vim.opt.backup = false
vim.opt.undodir = os.getenv "HOME" .. "/.vim/undodir"
vim.opt.undofile = true
vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.termguicolors = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "no"
vim.opt.isfname:append "@-@"
vim.opt.updatetime = 1000
vim.opt.mouse = ""
vim.opt.ruler = false
-- statusline options live in config/statusline.lua

-- show trailing spaces as a dot; tabs render as plain whitespace
-- (tab must stay set, otherwise 'list' shows tabs as ^I)
vim.opt.list = true
vim.opt.listchars = { tab = "  ", trail = "·", nbsp = "␣" }

-- slightly see-through popup menus and floats
vim.opt.pumblend = 12
