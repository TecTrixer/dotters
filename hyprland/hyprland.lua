------------------------------------------------------------
-- Monitors
------------------------------------------------------------
-- hl.monitor({ output = "DP-2",     mode = "2560x1440@144", position = "0x0",     scale = 1 })
-- hl.monitor({ output = "HDMI-A-2", mode = "3840x2160@60",  position = "2560x0",  scale = 1.33 })
-- hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60",  position = "-1920x0", scale = 1 })
hl.monitor({ output = "HDMI-A-2",     mode = "2560x1440@144", position = "0x0",     scale = 1 })
hl.monitor({ output = "DP-2", mode = "3840x2160@60",  position = "2560x0",  scale = 1.33 })
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60",  position = "-1920x0", scale = 1 })

------------------------------------------------------------
-- Common applications
------------------------------------------------------------
local terminal    = "ghostty"
local fileManager = "nautilus"
local browser     = "firefox"
local menu  = [[rofi -show combi -combi-mode window,drun,combi -show-icons -font "Fira Code 18"]]
local calc  = [[rofi -show calc -modi calc -no-show-match -no-sort -calc-command "echo -n '\{result\}' | wl-copy" -font "Fira Code 18"]]
local power = [[rofi -show p -modi "p:/usr/bin/rofi-power-menu --choices=shutdown/reboot/suspend/lockscreen --confirm=shutdown/reboot/suspend" -font "Fira Code 20"]]

------------------------------------------------------------
-- Workspace -> monitor assignment
------------------------------------------------------------
-- hl.workspace_rule({ workspace = "1",  monitor = "DP-2",     default = true })
-- hl.workspace_rule({ workspace = "2",  monitor = "HDMI-A-1", default = true })
-- hl.workspace_rule({ workspace = "3",  monitor = "HDMI-A-1" })
-- hl.workspace_rule({ workspace = "4",  monitor = "DP-2" })
-- hl.workspace_rule({ workspace = "5",  monitor = "DP-2" })
-- hl.workspace_rule({ workspace = "6",  monitor = "HDMI-A-2", default = true })
-- hl.workspace_rule({ workspace = "7",  monitor = "HDMI-A-2" })
-- hl.workspace_rule({ workspace = "8",  monitor = "HDMI-A-2" })
-- hl.workspace_rule({ workspace = "9",  monitor = "HDMI-A-2" })
-- hl.workspace_rule({ workspace = "10", monitor = "HDMI-A-2" })
hl.workspace_rule({ workspace = "1",  monitor = "HDMI-A-2",     default = true })
hl.workspace_rule({ workspace = "2",  monitor = "HDMI-A-1", default = true })
hl.workspace_rule({ workspace = "3",  monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "4",  monitor = "HDMI-A-2" })
hl.workspace_rule({ workspace = "5",  monitor = "HDMI-A-2" })
hl.workspace_rule({ workspace = "6",  monitor = "DP-2", default = true })
hl.workspace_rule({ workspace = "7",  monitor = "DP-2" })
hl.workspace_rule({ workspace = "8",  monitor = "DP-2" })
hl.workspace_rule({ workspace = "9",  monitor = "DP-2" })
hl.workspace_rule({ workspace = "10", monitor = "DP-2" })

------------------------------------------------------------
-- Environment
------------------------------------------------------------
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

------------------------------------------------------------
-- Autostart
------------------------------------------------------------
-- runs on start AND on every reload
local function apply_theme()
    hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme 'Nordic'")
end
hl.on("hyprland.start", apply_theme)
hl.on("config.reloaded", apply_theme)

-- runs on start only
hl.on("hyprland.start", function()
    hl.exec_cmd("systemctl --user start hyprpolkitagent") -- auth agent
    hl.exec_cmd("dunst")                                  -- notification agent
    hl.exec_cmd("clipse -listen")                         -- clipboard manager
    hl.exec_cmd("wpaperd -d")                             -- random wallpaper + daemon
    hl.exec_cmd("waybar")                                 -- top bar
    hl.exec_cmd("synology-drive")                         -- synology drive sync
    hl.exec_cmd("hyprshade auto")                         -- blue light filter
    hl.exec_cmd("hypridle")
end)

------------------------------------------------------------
-- General config
------------------------------------------------------------
hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 5,
        border_size = 3,
        col = {
            active_border = "rgba(edbf69ff)",
            inactive_border = "rgba(666666ff)",
        },
        layout = "dwindle",
    },

    decoration = {
        rounding = 5,
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    misc = {
        force_default_wallpaper = -1, -- set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo = true,
    },

    input = {
        kb_layout = "us-german",
        kb_options = "fkeys:basic_13-24",
        follow_mouse = 1,
        accel_profile = "flat",
        sensitivity = 0,
    },
})

------------------------------------------------------------
-- Animations
------------------------------------------------------------
hl.curve("myBezier", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.05} } })

hl.animation({ leaf = "windows",     enabled = true, speed = 3, bezier = "myBezier" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 7, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border",      enabled = true, speed = 1, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "default" })
hl.animation({ leaf = "fade",        enabled = true, speed = 7, bezier = "default" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 6, bezier = "default" })

------------------------------------------------------------
-- Keybinds
------------------------------------------------------------
local mainMod = "SUPER"

-- Common applications
hl.bind(mainMod .. " + Space",  hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + K",      hl.dsp.exec_cmd(calc))
hl.bind(mainMod .. " + V",      hl.dsp.exec_cmd(terminal .. " --title=clipse -e 'clipse'"))
hl.bind(mainMod .. " + Delete", hl.dsp.exec_cmd(power))
hl.bind(mainMod .. " + B",      hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + C",      hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))
hl.bind(mainMod .. " + M",      hl.dsp.exec_cmd("easyeffects & spotify-launcher"))
hl.bind(mainMod .. " + E",      hl.dsp.exec_cmd(fileManager))

-- Control existing windows
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo()) -- dwindle

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,           hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key,   hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"),   { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),   { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl s 10%+"),                         { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"),                         { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

------------------------------------------------------------
-- Window rules
------------------------------------------------------------

-- Clipse, clipboard manager
hl.window_rule({
    name = "Clipse",
    match = { title = "clipse" },
    float = true,
    size = "622 652",
})

-- Spotify
hl.window_rule({
    name = "Spotify",
    match = { class = "^(Spotify)$" },
    workspace = "2",
    float = true,
    size = "(monitor_w*0.8) (monitor_h - 49)",
    move = "(3) (44)",
})

-- EasyEffects
hl.window_rule({
    name = "EasyEffects",
    match = { title = "^(Easy Effects)$" },
    workspace = "2",
    float = true,
    size = "(363) (672)",
    move = "(1550) (49)",
})

-- Discord
hl.window_rule({
    name = "Discord",
    match = { class = "^(discord)$" },
    workspace = "3",
    float = true,
    size = "(monitor_w*0.8) (monitor_h - 49)",
    move = "(3) (44)",
})

-- Jellyfin
hl.window_rule({
    name = "Jellyfin",
    match = { title = "^(Jellyfin Media Player)$" },
    workspace = "7",
    fullscreen = true,
})

-- Ignore maximize requests from apps
hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})
