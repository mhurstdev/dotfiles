-- ~/.config/wezterm/wezterm.lua — dusk
--
-- The same palette lives in three places; change them together:
--   .config/nvim/colors/dusk.lua
--   .config/wezterm/wezterm.lua   (this file)
--   .config/tmux/tmux.conf
local wezterm = require "wezterm"
local config = wezterm.config_builder()

local is_windows = wezterm.target_triple:find "windows" ~= nil

-- Palette ------------------------------------------------------------------
local p = {
	bg = "#0e0e0e",
	bg_menu = "#2a2c2c",
	bg_visual = "#2b3640",
	fg = "#dcdcdc",
	fg_dim = "#bcbebf",
	fg_bright = "#fcfcfc",
	comment = "#6a6570",
	blue = "#9fbad0",
	yellow = "#d8dea6",
	yellow_hi = "#eef2c4",
	red = "#d98c8c",
	green = "#a9c9a0",
	magenta = "#b7a3c9",
	cyan = "#9cc7c4",
}

config.colors = {
	foreground = p.fg,
	background = p.bg,
	cursor_bg = p.yellow,
	cursor_fg = p.bg,
	cursor_border = p.yellow,
	selection_fg = p.fg_bright,
	selection_bg = p.bg_visual,
	scrollbar_thumb = p.bg_menu,
	split = p.bg_menu,
	compose_cursor = p.blue,
	visual_bell = p.bg_menu,

	ansi = { "#1c1d1e", p.red, p.green, p.yellow, p.blue, p.magenta, p.cyan, p.fg_dim },
	brights = { p.comment, "#e8a5a5", "#bfdab7", p.yellow_hi, "#b9d0e2", "#cbbadb", "#b6dad7", p.fg_bright },
}

-- Window -------------------------------------------------------------------
-- tmux draws the tab strip, so WezTerm's tabs are off
config.enable_tab_bar = false
config.window_padding = { left = "1cell", right = "1cell", top = "0.5cell", bottom = 0 }

-- Background image, heavily faded: the image sits underneath a near-opaque
-- layer of the theme background, so only a hint of it shows through.
-- Lower `opacity` on the second layer to make the image more visible.
config.background = {
	{
		source = { File = wezterm.config_dir .. "/background.jpg" },
		horizontal_align = "Center",
		vertical_align = "Middle",
		width = "Cover",
		height = "Cover",
		repeat_x = "NoRepeat",
		repeat_y = "NoRepeat",
	},
	{
		source = { Color = p.bg },
		width = "100%",
		height = "100%",
		opacity = 0.96,
	},
}

-- WSL domains only exist on Windows; on macOS/Linux this would make
-- wezterm-gui abort at startup ("desired default domain ... was not found in mux").
if is_windows then
	config.default_domain = "WSL:Ubuntu-26.04"
end

-- Font ---------------------------------------------------------------------
config.font = wezterm.font "TX-02"
config.font_size = 16
-- no ligatures: `:=` and `!=` stay as typed
config.harfbuzz_features = { "calt=0", "clig=0", "liga=0" }

-- Keys ---------------------------------------------------------------------
-- Left Option composes like the right one does by default, so Option+3
-- types `#` on a UK layout. Left Option no longer sends Alt/Meta.
config.send_composed_key_when_left_alt_is_pressed = true

return config
