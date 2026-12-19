-- Example configuration https://github.com/hyprwm/Hyprland/blob/main/example/hyprland.lua

-- VARIABLES
local mainMod = "SUPER"
local shiftMod = "SHIFT"

-- Programs
local terminal = "kitty"
local fileManager = "pcmanfm"
local menu = "rofi -modi drun -show drun -display-drun 'Run:'"
local browser = "app.zen_browser.zen"
local brave = "com.brave.Browser"
local emacs = "emacsclient -c -a ' '"

-- ENVIRONMENT VARIABLES
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- MONITORS
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "auto"
})

-- AUTOSTART
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar &")
    hl.exec_cmd("waypaper --restore &")
    hl.exec_cmd("nm-applet &")
    hl.exec_cmd("swaync &")
    hl.exec_cmd("emacs --daemon &")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)

-- CONFIGURATION
hl.config({
    -- Input
    input = {
        -- kb_layout = "us",
        kb_layout = "latam",
        follow_mouse = 1,
        sensitivity = 0,
        touchpad = {
            natural_scroll = false
        }
    },

    -- General
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
        col = {
            active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },
    },

    -- Decoration
    decoration = {
        rounding = 8,
        active_opacity = 1.0,
        inactive_opacity = 0.9,
        shadow = {
            enabled = false,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)"
        },
        blur = {
            enabled = true,
            size = 8,
            ignore_opacity = true,
            passes = 3,
            vibrancy = 0.1696
        }
    },

    -- Animations
    animations = {
        enabled = true,
    },

    -- Dwindle Layout
    dwindle = {
        preserve_split = true
    },

    -- Master Layout
    master = {
        new_status = "master"
    },

    -- Misc
    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo = false
    },

    -- Cursor
    cursor = {
        no_hardware_cursors = true,
        enable_hyprcursor = true,
    },

    -- Scrolling
    scrolling ={
        fullscreen_on_one_column = true
    },
})

-- ANIMATIONS (curves and individual animations)
hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 7, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "default" })

-- WINDOW RULES
hl.window_rule({
    name = "kCalc",
    match = { class = "kCalc" },
    float = true
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- KEYBINDINGS
-- Toggle floating
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))

-- Fullscreen
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))

hl.bind(mainMod .. " + Q", hl.dsp.exit())

hl.bind(mainMod .. " + " .. shiftMod .. " + Return", hl.dsp.exec_cmd(menu))

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))

hl.bind(mainMod ..  "+" .. shiftMod .. " + C", hl.dsp.window.close())

hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))

hl.bind(mainMod .. " + " .. shiftMod .. " + B", hl.dsp.exec_cmd(brave))

hl.bind(mainMod .. " + " .. shiftMod .. " + E", hl.dsp.exec_cmd(emacs))

hl.bind(mainMod .. " + " .. shiftMod .. " + R", hl.dsp.exec_cmd("dm-radio.sh"))
hl.bind(mainMod .. " + " .. shiftMod .. " + D", hl.dsp.exec_cmd("dm-documents.sh"))
hl.bind(mainMod .. " + " .. shiftMod .. " + L", hl.dsp.exec_cmd("dm-logout.sh"))
hl.bind(mainMod .. " + " .. shiftMod .. " + Y", hl.dsp.exec_cmd("dm-youtube.sh"))

hl.bind(mainMod .. " + " .. shiftMod .. " + P", hl.dsp.exec_cmd("pass-menu -- rofi -dmenu"))

-- Screenshots
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("hyprshot -m window --clipboard-only"))
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))
hl.bind(mainMod .. " + " .. shiftMod .. " + M", hl.dsp.exec_cmd("hyprshot -m window"))
hl.bind(mainMod .. " + " .. shiftMod .. " + G", hl.dsp.exec_cmd("hyprshot -m region"))

hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "down" }))

for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })

hl.bind("F3", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("F2", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("F1",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
