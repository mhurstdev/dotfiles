-- dusk: near-black, quiet greys, one blue bar and one yellow selection.
--
-- The same palette lives in three places; change them together:
--   .config/nvim/colors/dusk.lua   (this file)
--   .config/wezterm/wezterm.lua
--   .config/tmux/tmux.conf
--
-- Rules of the theme:
--   blue   = structure   (statusline, borders, titles, active pane)
--   yellow = "you are here" (menu/picker selection, cursor, matches, functions)

vim.cmd.highlight "clear"
if vim.fn.exists "syntax_on" == 1 then
	vim.cmd.syntax "reset"
end
vim.o.background = "dark"
vim.g.colors_name = "dusk"

local p = {
	bg = "#0e0e0e",
	bg_dark = "#070707", -- floats, docs
	bg_line = "#1e1e1e", -- cursorline
	bg_menu = "#2a2c2c", -- completion menu
	bg_visual = "#2b3640",
	tab = "#9fa19f", -- the grey tab strip

	fg = "#dcdcdc",
	fg_dim = "#bcbebf",
	fg_bright = "#fcfcfc",
	muted = "#838a96",
	keyword = "#8a808c",
	comment = "#6a6570",
	whitespace = "#48435c",
	field = "#a0a6ad",
	type = "#aaa3b8",
	string = "#bcc7bb",
	number = "#d3b9a0",

	blue = "#9fbad0",
	blue_fg = "#1c2f3f", -- text on blue
	yellow = "#d8dea6",
	yellow_hi = "#eef2c4", -- functions
	yellow_fg = "#272d02", -- text on yellow

	red = "#d98c8c",
	orange = "#d9a98c",
	green = "#a9c9a0",
	cyan = "#9cc7c4",
	magenta = "#b7a3c9",
}

local function hl(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

local groups = {
	-- editor ---------------------------------------------------------------
	-- no bg on the main text area: the terminal background (and WezTerm's
	-- faded image) shows through
	Normal = { fg = p.fg },
	NormalNC = { fg = p.fg },
	NormalFloat = { fg = p.fg, bg = p.bg_dark },
	FloatBorder = { fg = p.blue, bg = p.bg_dark },
	FloatTitle = { fg = p.blue_fg, bg = p.blue, bold = true },
	FloatFooter = { fg = p.muted, bg = p.bg_dark },
	Cursor = { fg = p.bg, bg = p.yellow },
	CursorLine = { bg = p.bg_line },
	CursorColumn = { bg = p.bg_line },
	ColorColumn = { bg = p.bg_line },
	LineNr = { fg = p.whitespace },
	CursorLineNr = { fg = p.yellow, bold = true },
	SignColumn = {},
	FoldColumn = { fg = p.whitespace },
	Folded = { fg = p.muted, bg = p.bg_line },
	WinSeparator = { fg = p.bg_menu },
	VertSplit = { link = "WinSeparator" },
	EndOfBuffer = { fg = p.bg },
	NonText = { fg = p.whitespace },
	Whitespace = { fg = p.whitespace },
	SpecialKey = { fg = p.whitespace },
	Conceal = { fg = p.comment },
	Directory = { fg = p.blue },
	Title = { fg = p.fg_bright, bold = true },
	MatchParen = { fg = p.yellow_hi, bold = true },

	Visual = { bg = p.bg_visual },
	VisualNOS = { bg = p.bg_visual },
	Search = { fg = p.yellow_fg, bg = p.yellow },
	IncSearch = { fg = p.yellow_fg, bg = p.yellow_hi, bold = true },
	CurSearch = { link = "IncSearch" },
	Substitute = { fg = p.bg, bg = p.orange },

	-- the blue bar, and the grey strip
	StatusLine = { fg = p.blue_fg, bg = p.blue },
	StatusLineNC = { fg = p.muted, bg = p.bg_line },
	DuskStatusMode = { fg = p.blue_fg, bg = p.blue, bold = true },
	TabLine = { fg = p.muted, bg = p.bg_line },
	TabLineSel = { fg = p.fg_bright, bg = p.bg_menu, bold = true },
	TabLineFill = { bg = p.tab },
	WinBar = { fg = p.fg_dim, bold = true },
	WinBarNC = { fg = p.muted },

	-- the yellow menu
	Pmenu = { fg = p.fg_dim, bg = p.bg_menu },
	PmenuSel = { fg = p.yellow_fg, bg = p.yellow },
	PmenuKind = { fg = p.field, bg = p.bg_menu },
	PmenuKindSel = { link = "PmenuSel" },
	PmenuExtra = { fg = p.comment, bg = p.bg_menu },
	PmenuExtraSel = { link = "PmenuSel" },
	PmenuMatch = { fg = p.fg_bright, bold = true },
	PmenuMatchSel = { fg = p.yellow_fg, bold = true },
	PmenuSbar = { bg = p.bg_menu },
	PmenuThumb = { bg = p.fg_dim },
	WildMenu = { link = "PmenuSel" },
	QuickFixLine = { fg = p.yellow_fg, bg = p.yellow },

	-- messages
	ModeMsg = { fg = p.fg, bold = true },
	MoreMsg = { fg = p.blue },
	MsgArea = { fg = p.fg },
	Question = { fg = p.blue },
	ErrorMsg = { fg = p.red },
	WarningMsg = { fg = p.orange },

	-- diff / spell
	DiffAdd = { bg = "#16221a" },
	DiffChange = { bg = "#161d26" },
	DiffDelete = { fg = p.red, bg = "#261616" },
	DiffText = { bg = "#2a3d50" },
	Added = { fg = p.green },
	Changed = { fg = p.blue },
	Removed = { fg = p.red },
	SpellBad = { undercurl = true, sp = p.red },
	SpellCap = { undercurl = true, sp = p.orange },
	SpellRare = { undercurl = true, sp = p.magenta },
	SpellLocal = { undercurl = true, sp = p.cyan },

	-- syntax ---------------------------------------------------------------
	Comment = { fg = p.comment, italic = true },
	Constant = { fg = p.number },
	String = { fg = p.string },
	Character = { fg = p.string },
	Number = { fg = p.number },
	Boolean = { fg = p.number },
	Float = { fg = p.number },
	Identifier = { fg = p.fg },
	Function = { fg = p.yellow_hi },
	Statement = { fg = p.keyword },
	Keyword = { fg = p.keyword },
	Conditional = { fg = p.keyword },
	Repeat = { fg = p.keyword },
	Label = { fg = p.keyword },
	Exception = { fg = p.keyword },
	Operator = { fg = p.fg_dim },
	PreProc = { fg = p.keyword },
	Include = { fg = p.keyword },
	Define = { fg = p.keyword },
	Macro = { fg = p.magenta },
	Type = { fg = p.type },
	StorageClass = { fg = p.keyword },
	Structure = { fg = p.type },
	Typedef = { fg = p.type },
	Special = { fg = p.field },
	SpecialChar = { fg = p.orange },
	Delimiter = { fg = p.fg_dim },
	Tag = { fg = p.blue },
	Underlined = { underline = true },
	Error = { fg = p.red },
	Todo = { fg = p.yellow_fg, bg = p.yellow, bold = true },

	-- treesitter -----------------------------------------------------------
	["@variable"] = { fg = p.fg },
	["@variable.builtin"] = { fg = p.type, italic = true },
	["@variable.parameter"] = { fg = p.fg, italic = true },
	["@variable.member"] = { fg = p.field },
	["@property"] = { fg = p.field },
	["@constant"] = { fg = p.number },
	["@constant.builtin"] = { fg = p.number, italic = true },
	["@module"] = { fg = p.fg },
	["@label"] = { fg = p.keyword },
	["@string"] = { link = "String" },
	["@string.escape"] = { fg = p.orange },
	["@string.regexp"] = { fg = p.orange },
	["@string.special.url"] = { fg = p.blue, underline = true },
	["@type"] = { fg = p.type },
	["@type.builtin"] = { fg = p.type, italic = true },
	["@attribute"] = { fg = p.magenta },
	["@function"] = { link = "Function" },
	["@function.builtin"] = { fg = p.yellow_hi },
	["@function.call"] = { link = "Function" },
	["@function.method"] = { link = "Function" },
	["@function.method.call"] = { link = "Function" },
	["@function.macro"] = { link = "Macro" },
	["@constructor"] = { fg = p.type },
	["@constructor.lua"] = { fg = p.fg_dim },
	["@operator"] = { link = "Operator" },
	["@keyword"] = { link = "Keyword" },
	["@keyword.function"] = { fg = p.keyword },
	["@keyword.return"] = { fg = p.keyword, italic = true },
	["@punctuation.delimiter"] = { fg = p.fg_dim },
	["@punctuation.bracket"] = { fg = p.fg_dim },
	["@punctuation.special"] = { fg = p.field },
	["@comment"] = { link = "Comment" },
	["@comment.todo"] = { link = "Todo" },
	["@comment.note"] = { fg = p.blue_fg, bg = p.blue, bold = true },
	["@comment.warning"] = { fg = p.bg, bg = p.orange, bold = true },
	["@comment.error"] = { fg = p.bg, bg = p.red, bold = true },
	["@tag"] = { fg = p.blue },
	["@tag.builtin"] = { fg = p.blue },
	["@tag.attribute"] = { fg = p.field, italic = true },
	["@tag.delimiter"] = { fg = p.keyword },
	["@markup.heading"] = { fg = p.fg_bright, bold = true },
	["@markup.strong"] = { bold = true },
	["@markup.italic"] = { italic = true },
	["@markup.strikethrough"] = { strikethrough = true },
	["@markup.link"] = { fg = p.blue },
	["@markup.link.url"] = { fg = p.blue, underline = true },
	["@markup.raw"] = { fg = p.string },
	["@markup.list"] = { fg = p.keyword },
	["@markup.quote"] = { fg = p.muted, italic = true },
	["@diff.plus"] = { link = "Added" },
	["@diff.minus"] = { link = "Removed" },
	["@diff.delta"] = { link = "Changed" },

	-- lsp ------------------------------------------------------------------
	["@lsp.type.variable"] = {}, -- let treesitter decide
	["@lsp.type.property"] = { fg = p.field },
	["@lsp.type.parameter"] = { fg = p.fg, italic = true },
	["@lsp.type.namespace"] = { fg = p.fg },
	["@lsp.type.macro"] = { link = "Macro" },
	["@lsp.type.comment"] = {},
	["@lsp.mod.deprecated"] = { strikethrough = true },
	LspReferenceText = { bg = p.bg_line },
	LspReferenceRead = { bg = p.bg_line },
	LspReferenceWrite = { bg = p.bg_line, underline = true },
	LspSignatureActiveParameter = { fg = p.yellow_hi, bold = true },
	LspInlayHint = { fg = p.comment, italic = true },
	LspCodeLens = { fg = p.comment },

	DiagnosticError = { fg = p.red },
	DiagnosticWarn = { fg = p.orange },
	DiagnosticInfo = { fg = p.blue },
	DiagnosticHint = { fg = p.magenta },
	DiagnosticOk = { fg = p.green },
	DiagnosticUnderlineError = { undercurl = true, sp = p.red },
	DiagnosticUnderlineWarn = { undercurl = true, sp = p.orange },
	DiagnosticUnderlineInfo = { undercurl = true, sp = p.blue },
	DiagnosticUnderlineHint = { undercurl = true, sp = p.magenta },
	DiagnosticUnnecessary = { fg = p.comment },
	DiagnosticDeprecated = { strikethrough = true, sp = p.muted },

	-- blink.cmp ------------------------------------------------------------
	BlinkCmpMenu = { link = "Pmenu" },
	BlinkCmpMenuBorder = { fg = p.bg_menu, bg = p.bg_menu },
	BlinkCmpMenuSelection = { link = "PmenuSel" },
	BlinkCmpScrollBarThumb = { bg = p.fg_dim },
	BlinkCmpScrollBarGutter = { bg = p.bg_menu },
	BlinkCmpLabel = { fg = p.fg_dim },
	BlinkCmpLabelMatch = { bold = true },
	BlinkCmpLabelDeprecated = { fg = p.comment, strikethrough = true },
	BlinkCmpLabelDetail = { fg = p.comment },
	BlinkCmpLabelDescription = { fg = p.comment },
	BlinkCmpKind = { fg = p.field },
	BlinkCmpSource = { fg = p.comment },
	BlinkCmpGhostText = { fg = p.comment, italic = true },
	BlinkCmpDoc = { fg = p.fg, bg = p.bg_dark },
	BlinkCmpDocBorder = { fg = p.bg_dark, bg = p.bg_dark },
	BlinkCmpDocSeparator = { fg = p.whitespace, bg = p.bg_dark },
	BlinkCmpDocCursorLine = { bg = p.bg_line },
	BlinkCmpSignatureHelp = { fg = p.fg, bg = p.bg_dark },
	BlinkCmpSignatureHelpBorder = { fg = p.blue, bg = p.bg_dark },
	BlinkCmpSignatureHelpActiveParameter = { link = "LspSignatureActiveParameter" },

	-- telescope ------------------------------------------------------------
	TelescopeNormal = { fg = p.fg_dim, bg = p.bg_dark },
	TelescopeBorder = { fg = p.blue, bg = p.bg_dark },
	TelescopePromptNormal = { fg = p.fg_bright, bg = p.bg_dark },
	TelescopePromptBorder = { fg = p.blue, bg = p.bg_dark },
	TelescopePromptPrefix = { fg = p.yellow, bg = p.bg_dark, bold = true },
	TelescopePromptCounter = { fg = p.comment, bg = p.bg_dark },
	TelescopePromptTitle = { fg = p.blue_fg, bg = p.blue, bold = true },
	TelescopeResultsNormal = { fg = p.fg_dim, bg = p.bg_dark },
	TelescopeResultsBorder = { fg = p.blue, bg = p.bg_dark },
	TelescopeResultsTitle = { fg = p.blue, bg = p.bg_dark, bold = true },
	TelescopeResultsComment = { fg = p.comment },
	TelescopePreviewNormal = { fg = p.fg, bg = p.bg_dark },
	TelescopePreviewBorder = { fg = p.blue, bg = p.bg_dark },
	TelescopePreviewTitle = { fg = p.blue, bg = p.bg_dark, bold = true },
	TelescopeSelection = { fg = p.yellow_fg, bg = p.yellow },
	TelescopeSelectionCaret = { fg = p.yellow_fg, bg = p.yellow, bold = true },
	TelescopeMultiSelection = { fg = p.yellow },
	TelescopeMatching = { bold = true, underline = true },

	-- oil / trouble / flash / lazy / mason ---------------------------------
	OilDir = { fg = p.blue, bold = true },
	OilDirIcon = { fg = p.blue },
	OilFile = { fg = p.fg },
	OilLink = { fg = p.cyan },
	OilCreate = { fg = p.green },
	OilDelete = { fg = p.red },
	OilMove = { fg = p.orange },
	OilCopy = { fg = p.yellow },
	OilChange = { fg = p.orange },

	TroubleNormal = { fg = p.fg },
	TroubleNormalNC = { fg = p.fg },
	TroubleText = { fg = p.fg_dim },
	TroubleCount = { fg = p.blue_fg, bg = p.blue, bold = true },
	TroubleIndent = { fg = p.whitespace },

	FlashLabel = { fg = p.yellow_fg, bg = p.yellow_hi, bold = true },
	FlashMatch = { fg = p.blue_fg, bg = p.blue },
	FlashCurrent = { fg = p.yellow_fg, bg = p.yellow },
	FlashBackdrop = { fg = p.comment },

	LazyNormal = { fg = p.fg, bg = p.bg_dark },
	LazyButton = { fg = p.fg_dim, bg = p.bg_line },
	LazyButtonActive = { fg = p.yellow_fg, bg = p.yellow, bold = true },
	LazyH1 = { fg = p.blue_fg, bg = p.blue, bold = true },
	LazySpecial = { fg = p.blue },
	MasonNormal = { fg = p.fg, bg = p.bg_dark },
	MasonHeader = { fg = p.blue_fg, bg = p.blue, bold = true },
	MasonHighlight = { fg = p.blue },
	MasonHighlightBlock = { fg = p.yellow_fg, bg = p.yellow },
	MasonHighlightBlockBold = { fg = p.yellow_fg, bg = p.yellow, bold = true },
	MasonMutedBlock = { fg = p.fg_dim, bg = p.bg_line },
}

for group, opts in pairs(groups) do
	hl(group, opts)
end

-- :terminal uses the same 16 colours as wezterm
local ansi = {
	"#1c1d1e", p.red, p.green, p.yellow, p.blue, p.magenta, p.cyan, p.fg_dim,
	p.comment, "#e8a5a5", "#bfdab7", p.yellow_hi, "#b9d0e2", "#cbbadb", "#b6dad7", p.fg_bright,
}
for i, colour in ipairs(ansi) do
	vim.g["terminal_color_" .. (i - 1)] = colour
end
