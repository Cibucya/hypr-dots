-- Programs
local terminal = "kitty"
local browser = "firefox"
local fileManager = "dolphin"
local menu = "rofi -show combi -combi-modes drun,run,emoji,ssh -modes combi"
local menuBar = "quickshell"
local wallpaperUtil = "hyprpaper"


--------------------------------------------------------------------------------


-- Monitors
hl.monitor({
	output = "",
	mode = "2560x1440@180",
	position = "auto",
	-- scale = "auto"
	scale = 1.25
})


--------------------------------------------------------------------------------


-- Input
hl.config({
	input = {
		kb_layout = "us, ru",
		kb_variant = "dvorak",
		kb_options = "grp:win_space_toggle, caps:escape",
		follow_mouse = 1,
		-- -1.0 - 1.0, 0 means no modification.
		sensitivity = 0,
		repeat_rate = 45,
		repeat_delay = 200,
		touchpad = {
			natural_scroll = false,
		},
	},
})


--------------------------------------------------------------------------------


-- Binds
hl.config({
	binds = {
		scroll_event_delay = 0,
		hide_special_on_workspace_change = true,
	},
})

local mod = "SUPER"

local function bind(combo, action, opts)
	hl.bind(combo, action, opts)
end

-- Apps & utilities
bind(mod .. " + T", hl.dsp.exec_cmd(terminal))
bind(mod .. " + I", hl.dsp.exec_cmd(fileManager))
bind(mod .. " + E", hl.dsp.exec_cmd(menu))
bind(mod .. " + M", hl.dsp.exec_cmd("killall " .. menuBar .. " && " .. menuBar))
bind(mod .. " + X", hl.dsp.exec_cmd("killall " .. wallpaperUtil .. " && " .. wallpaperUtil))
bind(mod .. " + R", hl.dsp.exec_cmd("~/.config/hypr/scripts/screen_record.sh"))
bind("Scroll_Lock", hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle_autoclick.sh"))

-- Screenshots
bind("Print", hl.dsp.exec_cmd("hyprshot -m region --freeze --clipboard-only"))
bind(mod .. " + Print", hl.dsp.exec_cmd("hyprshot -m region --freeze -o ~/screenshots"))

-- Window management
bind(mod .. " + Q", hl.dsp.window.close())
bind(mod .. " + V", hl.dsp.window.float())
bind(mod .. " + W", hl.dsp.window.pseudo())
bind(mod .. " + F", hl.dsp.window.fullscreen())
bind(mod .. " + B", hl.dsp.layout("togglesplit"))

-- Mouse controls
bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Focus navigation (arrows)
bind(mod .. " + Left",	hl.dsp.focus({ direction = "left" }))
bind(mod .. " + Right", hl.dsp.focus({ direction = "right" }))
bind(mod .. " + Up",	hl.dsp.focus({ direction = "up" }))
bind(mod .. " + Down",	hl.dsp.focus({ direction = "down" }))

-- Focus navigation (vim)
bind(mod .. " + H", hl.dsp.focus({ direction = "left" }))
bind(mod .. " + J", hl.dsp.focus({ direction = "down" }))
bind(mod .. " + K", hl.dsp.focus({ direction = "up" }))
bind(mod .. " + L", hl.dsp.focus({ direction = "right" }))

-- Swap windows
bind(mod .. " + SHIFT + ALT + H", hl.dsp.window.swap({ direction = "left" }))
bind(mod .. " + SHIFT + ALT + J", hl.dsp.window.swap({ direction = "down" }))
bind(mod .. " + SHIFT + ALT + K", hl.dsp.window.swap({ direction = "up" }))
bind(mod .. " + SHIFT + ALT + L", hl.dsp.window.swap({ direction = "right" }))

-- Workspaces 1-10
for i = 1, 10 do
	local key = tostring(i % 10)
	bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scratchpad workspace
bind(mod .. " + S", hl.dsp.workspace.toggle_special("magic"))
bind(mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Text navigation & selection
bind("ALT + Left",	hl.dsp.send_shortcut({ mods = "", key = "Home" }))
bind("ALT + Right", hl.dsp.send_shortcut({ mods = "", key = "End" }))
bind("ALT + Up",	hl.dsp.send_shortcut({ mods = "", key = "Prior" }))
bind("ALT + Down",	hl.dsp.send_shortcut({ mods = "", key = "Next" }))

bind("ALT + SHIFT + Left",	hl.dsp.send_shortcut({ mods = "SHIFT", key = "Home" }))
bind("ALT + SHIFT + Right", hl.dsp.send_shortcut({ mods = "SHIFT", key = "End" }))
bind("ALT + SHIFT + Up",	hl.dsp.send_shortcut({ mods = "SHIFT", key = "Prior" }))
bind("ALT + SHIFT + Down",	hl.dsp.send_shortcut({ mods = "SHIFT", key = "Next" }))


-- Media & Hardware Controls
local media_binds = {
	-- Audio (Volume & Mute)
	{ "XF86AudioRaiseVolume",  "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+" },
	{ "XF86AudioLowerVolume",  "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-" },
	{ "XF86AudioMute",		   "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle" },
	{ "XF86AudioMicMute",	   "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle" },

	-- Display Brightness
	{ "XF86MonBrightnessUp",   "brightnessctl -e4 -n2 set 5%+" },
	{ "XF86MonBrightnessDown", "brightnessctl -e4 -n2 set 5%-" },

	-- Media Playback (requires playerctl)
	{ "XF86AudioNext",		   "playerctl next" },
	{ "XF86AudioPause",		   "playerctl play-pause" },
	{ "XF86AudioPlay",		   "playerctl play-pause" },
	{ "XF86AudioPrev",		   "playerctl previous" },
}

for _, b in ipairs(media_binds) do
	bind(b[1], hl.dsp.exec_cmd(b[2]), { locked = true })
end

-- Tests
local test_cmd = 'swaync-client -rs && notify-send "Hello Hyprland" "This is a test notification for swaync!" --icon=dialog-information'
bind("PAUSE", hl.dsp.exec_cmd(test_cmd))


--------------------------------------------------------------------------------
-- Look and feel


-- General
hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 10,
		border_size = 0,
		resize_on_border = false,
		allow_tearing = true, -- This thing may cause issues in games or something
		layout = "dwindle",

		-- Default
		-- col = {
		--	   active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
		--	   inactive_border = "rgba(595959aa)",
		-- },

		-- Polished Stainless Steel
		-- col = {
		--	   active_border = { colors = { "rgba(e6e8eaee)", "rgba(8a9099ee)", "rgba(e6e8eaee)", "rgba(50555cee)" }, angle = 45 },
		-- },

		-- Brushed Industrial Steel
		-- col = {
		--	   active_border = { colors = { "rgba(d1d5dbee)", "rgba(6b7280ee)", "rgba(374151ee)", "rgba(9ca3afee)" }, angle = 90 },
		-- },

		-- Gun metal / Titanium
		-- col = {
		--	   active_border = { colors = { "rgba(6b7280ee)", "rgba(1f2937ee)", "rgba(4b5563ee)", "rgba(111827ee)" }, angle = 45 },
		-- },

		-- Transparent
		-- col = {
		--	   inactive_border = "rgba(ffffff00)",
		-- },

		-- Blue steel
		col = {
			active_border = { colors = { "rgba(cbd5e1ee)", "rgba(64748bee)", "rgba(94a3b8ee)", "rgba(334155ee)" }, angle = 135 },
			inactive_border = "rgba(1e1e2ee0)",
		},
	},
})


--------------------------------------------------------------------------------


-- Decorations
hl.config({
	decoration = {
		rounding = 18,
		rounding_power = 6,

		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 0.95,

		-- config from end-4
		-- https://github.com/end-4/dots-hyprland/blob/main/dots/.config/hypr/hyprland/general.lua
		blur = {
			enabled = true,
			variant = "acrylic",
			acrylic = {
				aberration = 0.25,
				bulb = 30.0,
				clarity = 0.2,
				refraction = 48,
			},
			xray = true,
			special = true,
			new_optimizations = true,
			size = 10,
			passes = 3,
			brightness = 1,
			noise = 0.02,
			contrast = 0.89,
			vibrancy = 0.5,
			vibrancy_darkness = 0.5,
			popups = true,
			popups_ignorealpha = 0.6,
			input_methods = true,
			input_methods_ignorealpha = 0.8,
			ignore_opacity = false,
		},

		shadow = {
			enabled = true,
			-- ignore_window = true,
			range = 50,
			-- offset = "0 4",
			render_power = 4,
			color = "rgba(00000064)",
		},

		wobble = {
			enabled = false,
			mesh = 20,
			stiffness = 1000,
			damping = 40,
			mass = 0.0001,
			intensity = 0.3,
			value_epsilon = 1,
			velocity_epsilon = 2,
		},

		-- shadow = {
		--	   enabled = true,
		--	   range = 8,
		--	   render_power = 3,
		--	   color = "rgba(1a1a1aee)",
		-- },
	}
})


--------------------------------------------------------------------------------


hl.config({
	dwindle = {
		preserve_split = true,
		-- You probably want this
		force_split = 1,
	},
})


--------------------------------------------------------------------------------


hl.config({
	master = {
		new_status = "master",
	},
})


--------------------------------------------------------------------------------


hl.config({
	misc = {
		middle_click_paste = false,
		force_default_wallpaper = 0,
		disable_hyprland_logo = true,
	},
})


--------------------------------------------------------------------------------


hl.config({
	cursor = {
		zoom_factor = 1,
		zoom_rigid = false,
		zoom_disable_aa = true,
		hotspot_padding = 1,
	},
})


--------------------------------------------------------------------------------


-- Animations
-- Beziers / Curves
local easeOutQuint		   = hl.curve("easeOutQuint",		  { type = "bezier", points = { {0.23, 1.00}, {0.32, 1.00} } })
local easeInOutCubic	   = hl.curve("easeInOutCubic",		  { type = "bezier", points = { {0.65, 0.05}, {0.36, 1.00} } })
local linear			   = hl.curve("linear",				  { type = "bezier", points = { {0.00, 0.00}, {1.00, 1.00} } })
local almostLinear		   = hl.curve("almostLinear",		  { type = "bezier", points = { {0.50, 0.50}, {0.75, 1.00} } })
local quick				   = hl.curve("quick",				  { type = "bezier", points = { {0.15, 0.00}, {0.10, 1.00} } })
local fastInEaseOut		   = hl.curve("fastInEaseOut",		  { type = "bezier", points = { {0.38, 0.16}, {0.03, 0.98} } })

-- Spatial curves
local expressiveFastSpatial    = hl.curve("expressiveFastSpatial",	  { type = "bezier", points = { {0.42, 1.67}, {0.21, 0.90} } })
local expressiveSlowSpatial    = hl.curve("expressiveSlowSpatial",	  { type = "bezier", points = { {0.39, 1.29}, {0.35, 0.98} } })
local expressiveDefaultSpatial = hl.curve("expressiveDefaultSpatial", { type = "bezier", points = { {0.38, 1.21}, {0.22, 1.00} } })

-- Motion curves
local emphasizedDecel	   = hl.curve("emphasizedDecel",	  { type = "bezier", points = { {0.05, 0.70}, {0.10, 1.00} } })
local emphasizedAccel	   = hl.curve("emphasizedAccel",	  { type = "bezier", points = { {0.30, 0.00}, {0.80, 0.15} } })
local standardDecel		   = hl.curve("standardDecel",		  { type = "bezier", points = { {0.00, 0.00}, {0.00, 1.00} } })
local menu_decel		   = hl.curve("menu_decel",			  { type = "bezier", points = { {0.10, 1.00}, {0.00, 1.00} } })
local menu_accel		   = hl.curve("menu_accel",			  { type = "bezier", points = { {0.52, 0.03}, {0.72, 0.08} } })
local stall				   = hl.curve("stall",				  { type = "bezier", points = { {1.00, -0.10}, {0.70, 0.85} } })

-- Windows
hl.animation({ leaf = "windowsIn",	 enabled = true, speed = 3.0, bezier = "emphasizedDecel", style = "popin 80%" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 2.0, bezier = "emphasizedDecel", style = "popin 90%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3.0, bezier = "emphasizedDecel", style = "slide" })
hl.animation({ leaf = "fadeIn",		 enabled = true, speed = 3.0, bezier = "emphasizedDecel" })
hl.animation({ leaf = "fadeOut",	 enabled = true, speed = 2.0, bezier = "emphasizedDecel" })
hl.animation({ leaf = "border",		 enabled = true, speed = 10.0, bezier = "emphasizedDecel" })

-- Layers
hl.animation({ leaf = "layersIn",	 enabled = true, speed = 2.7, bezier = "emphasizedDecel", style = "popin 93%" })
hl.animation({ leaf = "layersOut",	 enabled = true, speed = 2.4, bezier = "menu_accel",	  style = "popin 94%" })

-- Fade
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 0.5, bezier = "menu_decel" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 2.7, bezier = "stall" })

-- Workspaces
hl.animation({ leaf = "workspaces",			 enabled = true, speed = 5.0, bezier = "menu_decel",	   style = "slide" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 2.8, bezier = "emphasizedDecel", style = "slidevert" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 1.2, bezier = "emphasizedAccel", style = "slidevert" })

-- Zoom
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 3.0, bezier = "standardDecel" })

-- Reference presets (disabled)
-- "global, 1, 10, default"
-- "border, 1, 5.39, easeOutQuint"
-- "windows, 1, 4.79, easeOutQuint"
-- "windowsIn, 1, 4.1, easeOutQuint, popin 87%"
-- "windowsOut, 1, 1.49, linear, popin 87%"
-- "windowsMove, 1, 5, fastInEaseOut, slide"
-- "fadeIn, 1, 1.73, almostLinear"
-- "fadeOut, 1, 1.46, almostLinear"
-- "fade, 1, 3.03, quick"
-- "layers, 1, 3.81, easeOutQuint"
-- "layersIn, 1, 4, easeOutQuint, fade"
-- "layersOut, 1, 1.5, linear, fade"
-- "fadeLayersIn, 0, 1, almostLinear"
-- "fadeLayersOut, 0, 1, almostLinear"
-- "workspaces, 1, 1.94, almostLinear, fade"
-- "workspacesIn, 1, 1, easeOutQuint, slidefade"
-- "workspacesOut, 1, 1, easeOutQuint, slidefade"

-- Default settings reference
-- "workspaces, 1, 1.94, almostLinear, fade"
-- "workspacesIn, 1, 1.21, almostLinear, fade"
-- "workspacesOut, 1, 1.94, almostLinear, fade"


--------------------------------------------------------------------------------
-- Windows and workspaces


-- Global
hl.window_rule({ name = "suppress_maximize", match = { class = ".*" }, suppress_event = "maximize" })

-- XWayland
hl.config({
	-- Fixes pixalization in xwayland-rendered application (e.g. steam, spotify,
	-- etc.)
	xwayland = {
		force_zero_scaling = true
	}
})


hl.window_rule({
	name = "fix_xwayland_dragging",
	match = { class = ".*", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
	no_focus = true,
})

-- Layer Rules
hl.layer_rule({ match = { namespace = "rofi" },		  blur = true, ignore_alpha = 0.0 })
--hl.layer_rule({ match = { namespace = "quickshell" }, blur = true })

-- Appearance
hl.window_rule({ name = "opacity_nautilus", match = { class = "^(org.gnome.Nautilus)$" }, opacity = "0.95 0.85" })

-- Workspaces
-- WS1
hl.window_rule({ name = "workspace_firefox",	match = { class = "^(firefox)$" }, workspace = 1 })

-- WS3
hl.window_rule({ name = "workspace_vesktop",	match = { class = "vesktop" }, workspace = 3 })
hl.window_rule({ name = "workspace_discord",	match = { class = "discord" }, workspace = 3 })
hl.window_rule({ name = "workspace_kotatogram", match = { class = "io.github.kotatogram" }, workspace = 3 })

-- WS4 (Silent)
hl.window_rule({ name = "workspace_steam",		  match = { class = "^(steam)$" }, workspace = "4 silent" })
hl.window_rule({ name = "workspace_dota2",		  match = { class = "dota2" }, workspace = "4 silent" })
hl.window_rule({ name = "workspace_drg",		  match = { class = "steam_app_548430" }, workspace = "4 silent" }) -- Deep Rock Galactic
hl.window_rule({ name = "workspace_satisfactory", match = { class = "steam_app_526870" }, workspace = "4 silent" }) -- Satisfactory

-- WS5
hl.window_rule({ name = "workspace_spotify", match = { class = "Spotify" }, workspace = 5 })
hl.window_rule({ name = "workspace_zenity",  match = { class = "zenity" },	workspace = "5 silent" })


--------------------------------------------------------------------------------


-- Environment variables
hl.env("XCURSOR_SIZE", 24)
hl.env("HYPRCURSOR_SIZE", 24)


--------------------------------------------------------------------------------


-- Autostart
hl.on("hyprland.start", function()
	hl.exec_cmd(browser)
	hl.exec_cmd("setxkbmap -layout 'us(dvorak),ru' -option 'grp:win_space_toggle,caps:escape'")
	hl.exec_cmd(wallpaperUtil)
	hl.exec_cmd(menuBar)
	hl.exec_cmd("swaync")
	hl.exec_cmd("udiskie")
	hl.exec_cmd("wl-paste --type text --watch cliphist store")
	hl.exec_cmd("wl-paste --type image --watch cliphist store")
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
	hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
	hl.exec_cmd("export XDG_CURRENT_DESKTOP=Hyprland")
end)
