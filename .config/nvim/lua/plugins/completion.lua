-- The yellow menu: `label  icon Kind  [Source]`, slightly see-through.
-- Colours: Pmenu / PmenuSel / BlinkCmp* in colors/dusk.lua.
local blend = 12

return {
	"saghen/blink.cmp",
	version = "1.*",
	opts = {
		completion = {
			menu = {
				winblend = blend,
				draw = {
					padding = 1,
					gap = 2,
					columns = {
						{ "label", "label_description", gap = 1 },
						{ "kind_icon", "kind", gap = 1 },
						{ "source_name" },
					},
					components = {
						source_name = {
							text = function(ctx)
								return "[" .. ctx.source_name .. "]"
							end,
						},
					},
				},
			},
			documentation = {
				auto_show = true,
				auto_show_delay_ms = 150,
				window = {
					winblend = blend,
				},
			},
		},
	},
}
