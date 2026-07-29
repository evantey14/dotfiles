-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices

-- For example, changing the color scheme:
config.color_scheme = "flexoki-dark"

config.window_background_opacity = 0.9

config.tab_max_width = 32 -- default 16; raise until your typical names fit

-- lets apps like nvim see CMD-modified keys (kitty keyboard protocol)
config.enable_kitty_keyboard = true

config.leader = { key = "a", mods = "CTRL", timeout_milliseconds = 1000 }
config.keys = {
	-- pane management
	{
		key = "_",
		mods = "LEADER|SHIFT",
		action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }),
	},
	{
		key = "-",
		mods = "LEADER",
		action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }),
	},
	{
		key = "x",
		mods = "LEADER",
		action = wezterm.action.CloseCurrentPane({ confirm = true }),
	},
	{
		key = "h",
		mods = "LEADER",
		action = wezterm.action.ActivatePaneDirection("Left"),
	},
	{
		key = "l",
		mods = "LEADER",
		action = wezterm.action.ActivatePaneDirection("Right"),
	},
	{
		key = "k",
		mods = "LEADER",
		action = wezterm.action.ActivatePaneDirection("Up"),
	},
	{
		key = "j",
		mods = "LEADER",
		action = wezterm.action.ActivatePaneDirection("Down"),
	},
	{
		key = "H",
		mods = "LEADER",
		action = wezterm.action.AdjustPaneSize({ "Left", 5 }),
	},
	{
		key = "J",
		mods = "LEADER",
		action = wezterm.action.AdjustPaneSize({ "Down", 5 }),
	},
	{ key = "K", mods = "LEADER|SHIFT", action = wezterm.action.AdjustPaneSize({ "Up", 5 }) },
	{
		key = "L",
		mods = "LEADER",
		action = wezterm.action.AdjustPaneSize({ "Right", 5 }),
	},

	-- tab management
	{
		key = "c",
		mods = "LEADER",
		action = wezterm.action.SpawnTab("CurrentPaneDomain"),
	},
	{ key = "h", mods = "LEADER|CTRL", action = wezterm.action.ActivateTabRelative(-1) },
	{ key = "l", mods = "LEADER|CTRL", action = wezterm.action.ActivateTabRelative(1) },
	{ key = "LeftArrow", mods = "CMD|SHIFT", action = wezterm.action.MoveTabRelative(-1) },
	{ key = "RightArrow", mods = "CMD|SHIFT", action = wezterm.action.MoveTabRelative(1) },
	{
		key = "R",
		mods = "CMD|SHIFT",
		action = wezterm.action.PromptInputLine({
			description = "Rename tab",
			action = wezterm.action_callback(function(window, pane, line)
				if line then
					window:active_tab():set_title(line)
				end
			end),
		}),
	},

	-- wezterm never encodes CMD-modified keys for the kitty protocol
	-- (wezterm/wezterm#4589), so send the CSI-u sequence for super+shift+c
	-- ourselves; nvim decodes it as <D-S-c>
	{ key = "C", mods = "CMD|SHIFT", action = wezterm.action.SendString("\x1b[99;10u") },
}

-- Update tab titles to include Claude indicator
wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
	local custom = tab.tab_title
	local pane_title = tab.active_pane.title or ""
	-- grab the first "word" of the pane title, which is where CC's state glyph sits
	local icon = pane_title:match("^(%S+)") or ""

	local label
	if custom and #custom > 0 then
		label = icon .. " [" .. custom .. "]" -- your name wins, icon rides along
	else
		label = pane_title -- no custom name → default behavior
	end

	-- hard-truncate so it always fits
	if #label > max_width - 2 then
		label = wezterm.truncate_right(label, max_width - 2)
	end
	return " " .. label .. " "
end)

-- and finally, return the configuration to wezterm
return config
