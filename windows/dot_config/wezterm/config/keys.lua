local wezterm = require("wezterm")
local act = wezterm.action

local M = {}

function M.apply_to_config(config)
	config.swallow_mouse_click_on_window_focus = true

	config.keys = {
		{
			key = "O",
			mods = "CTRL|SHIFT",
			action = act.ShowLauncherArgs({ flags = "FUZZY|LAUNCH_MENU_ITEMS|DOMAINS" }),
		},
	}
end

return M
