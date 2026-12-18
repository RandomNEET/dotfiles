local wezterm = require("wezterm")

local M = {}

function M.apply_to_config(config)
	config.color_scheme = "catppuccin-mocha"
	config.font = wezterm.font_with_fallback({
		"JetBrainsMono Nerd Font Mono",
		"Symbols Nerd Font Mono",
		"Microsoft YaHei UI",
		"Segoe UI Symbol",
		"Segoe UI Emoji",
	})

	config.window_decorations = "RESIZE"
	config.window_close_confirmation = "NeverPrompt"

	config.window_background_opacity = 0.8
	-- Acrylic / Mica / Tabbed / Disable
	config.win32_system_backdrop = "Acrylic"

	config.use_fancy_tab_bar = false
	config.hide_tab_bar_if_only_one_tab = true
	config.tab_max_width = 36
	config.colors = {
		tab_bar = {
			background = "rgba(0, 0, 0, 0)",
			active_tab = {
				bg_color = "rgba(49, 50, 68, 0.8)",
				fg_color = "#89b4fa",
				intensity = "Bold",
			},
			inactive_tab = {
				bg_color = "rgba(0, 0, 0, 0)",
				fg_color = "#9399b2",
			},
			inactive_tab_hover = {
				bg_color = "rgba(49, 50, 68, 0.5)",
				fg_color = "#cdd6f4",
			},
			new_tab = {
				bg_color = "rgba(0, 0, 0, 0)",
				fg_color = "#9399b2",
			},
			new_tab_hover = {
				bg_color = "rgba(49, 50, 68, 0.5)",
				fg_color = "#cdd6f4",
			},
		},
	}
end

wezterm.on("format-tab-title", function(tab, _, _, _, _, max_width)
	local title = tab.tab_title
	if not title or #title == 0 then
		title = tab.active_pane.title
	end
	local text = string.format("%d: %s", tab.tab_index + 1, title)
	local limit = math.max(1, max_width - 2)
	if wezterm.column_width(text) > limit then
		if limit > 1 then
			text = wezterm.truncate_right(text, limit - 1) .. "…"
		else
			text = wezterm.truncate_right(text, limit)
		end
	end
	return " " .. text .. " "
end)

return M
