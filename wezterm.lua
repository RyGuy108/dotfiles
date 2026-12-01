local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- General settings
config.automatically_reload_config = true
config.enable_tab_bar = false
config.window_decorations = "RESIZE"
config.window_close_confirmation = "NeverPrompt"
config.scrollback_lines = 10000

-- Theme and typography
config.color_scheme = "Rosé Pine Moon (Gogh)"
config.font = wezterm.font("JetBrainsMono Nerd Font", { weight = "Bold" })
config.font_size = 14
config.line_height = 1.1
config.default_cursor_style = "BlinkingBar"

-- Window padding
config.window_padding = {
	left = 15,
	right = 15,
	top = 10,
	bottom = 10,
}

-- Optional wallpaper: automatically enabled when the file exists
local wallpaper = wezterm.home_dir .. "/.config/wezterm/wallpaper.jpg"
local image = io.open(wallpaper, "rb")
if image then
	image:close()
	config.background = {
		{
			source = { File = wallpaper },
			hsb = { brightness = 0.25, saturation = 0.8, hue = 1.0 },
			width = "100%",
			height = "100%",
		},
		{
			source = { Color = "#2e3440" },
			width = "100%",
			height = "100%",
			opacity = 0.35,
		},
	}
end

-- Custom pane shortcuts
config.keys = {
	{
		key = "d",
		mods = "CMD",
		action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }),
	},
	{
		key = "d",
		mods = "CMD|SHIFT",
		action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }),
	},
	{
		key = "w",
		mods = "CMD",
		action = wezterm.action.CloseCurrentPane({ confirm = true }),
	},
	-- Navigate between panes
	{
		key = "LeftArrow",
		mods = "CMD|ALT",
		action = wezterm.action.ActivatePaneDirection("Left"),
	},
	{
		key = "RightArrow",
		mods = "CMD|ALT",
		action = wezterm.action.ActivatePaneDirection("Right"),
	},
	{
		key = "UpArrow",
		mods = "CMD|ALT",
		action = wezterm.action.ActivatePaneDirection("Up"),
	},
	{
		key = "DownArrow",
		mods = "CMD|ALT",
		action = wezterm.action.ActivatePaneDirection("Down"),
	},

	-- Temporarily maximize a pane
	{
		key = "z",
		mods = "CMD|SHIFT",
		action = wezterm.action.TogglePaneZoomState,
	},
}

-- Startup window: half screen width and half screen height
wezterm.on("gui-startup", function(cmd)
	local _, _, mux_window = wezterm.mux.spawn_window(cmd or {})
	local screens = wezterm.gui.screens()
	local screen = screens.active or screens.main
	mux_window:gui_window():set_inner_size(4 * math.floor(screen.width / 5), math.floor(3 * screen.height / 4))
end)

config.window_background_opacity = 0.85
config.macos_window_background_blur = 40
return config
