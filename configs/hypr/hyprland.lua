-- ═══════════════════════════════════════════════════════════
--  Serenity
--  Hyprland 0.57.x Lua configuration
-- ═══════════════════════════════════════════════════════════

---- PALETTE ----
local ink    = "23282A"  -- cool near-black, faint blue-green cast
local sage   = "5F7A66"  -- functional sage
local moss   = "6B7872"  -- muted gray-green (inactive chrome)

---- MONITORS ----
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "1.5",
    reserved = { top = 40 },
})

---- ENVIRONMENT ----
hl.env("XCURSOR_SIZE", "24")
-- hl.env("XCURSOR_THEME", "bloom")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")

---- AUTOSTART ----
hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpolkitagent")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("dunst")
    hl.exec_cmd("quickshell -c serenity")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd([[sh -c 'sleep 0.5; awww img "$(cat ~/.cache/serenity-wallpaper 2>/dev/null || echo $HOME/Pictures/Wallpapers/serenity.jpg)"']])
end)

---- GENERAL ----
hl.config({
    general = {
        gaps_in     = 7,
        gaps_out    = 14,
        border_size = 2,
        col = {
            active_border   = "rgba(" .. sage .. "FF)",
            inactive_border = "rgba(" .. moss .. "59)",
        },
        resize_on_border = true,
        allow_tearing    = false,
        layout           = "master",
    },
})

---- MASTER ----
hl.config({
    master = {
        new_status = "slave",
        mfact      = 0.55,
    },
})

---- DECORATION ----
hl.config({
    decoration = {
        rounding         = 18,
        active_opacity   = 1.0,
        inactive_opacity = 0.96,
        shadow = {
            enabled      = true,
            range        = 24,
            render_power = 2,
            color        = "rgba(" .. ink .. "33)",
        },
        blur = {
            enabled           = true,
            size              = 8,
            passes            = 4,
            ignore_opacity    = false,
            xray              = false,
            vibrancy          = 0,
            vibrancy_darkness = 0,
        },
    },
})

---- ANIMATIONS ----
hl.animation({ leaf = "windows",     enabled = true, speed = 2, bezier = "default", style = "slide" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 2, bezier = "default", style = "slide" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 2, bezier = "default" })
hl.animation({ leaf = "fade",        enabled = true, speed = 2, bezier = "default" })
hl.animation({ leaf = "border",       enabled = true, speed = 2, bezier = "default" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 2, bezier = "default", style = "slide" }) -- horizontal drift

---- INPUT ----
hl.config({
    input = {
        kb_layout    = "us",
        follow_mouse = 1,
        touchpad = {
            natural_scroll      = true,
            tap_to_click        = false,
            clickfinger_behavior = true,
        },
    },
})

---- GESTURES ----
-- three fingers
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

---- MISC ----
hl.config({
    misc = {
        force_default_wallpaper = 0,
    },
})

---- LAYER RULES ----
hl.layer_rule({ match = { namespace = "quickshell" }, blur = true })
hl.layer_rule({ match = { namespace = "quickshell" }, ignore_alpha = 0.6 })
-- Toasts slide from the right
hl.layer_rule({ match = { namespace = "notifications" }, animation = "slide from right" })

---- WINDOW RULES ----
hl.window_rule({
    name   = "float-pavu",
    match  = { class = "pavucontrol" },
    float  = true,
    center = true,
})
hl.window_rule({
    name   = "float-nm",
    match  = { class = "nm-connection-editor" },
    float  = true,
    center = true,
})
hl.window_rule({
    name   = "float-blueman",
    match  = { class = "blueman-manager" },
    float  = true,
    center = true,
})
hl.window_rule({
    name  = "float-pip",
    match = { title = "Picture-in-Picture" },
    float = true,
})

---- KEYBINDINGS ----
local mod = "SUPER"

-- Launchers / session
hl.bind(mod .. " + RETURN",        hl.dsp.exec_cmd("kitty"))
hl.bind(mod .. " + E",             hl.dsp.exec_cmd("dolphin"))
hl.bind(mod .. " + SPACE",         hl.dsp.exec_cmd("qs -c serenity ipc call serenity launcher"))
hl.bind(mod .. " + Q",             hl.dsp.window.close())
hl.bind(mod .. " + X",             hl.dsp.exec_cmd("hyprlock"))    -- [TUNE] mod+L is taken by focus-right
hl.bind(mod .. " + R",             hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mod .. " + SHIFT + ESCAPE", hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.exit()'"))

-- Wallpaper picker
hl.bind(mod .. " + W", hl.dsp.exec_cmd("qs -c serenity ipc call serenity toggleWallpapers"))

-- Focus (vim-style, card to card)
hl.bind(mod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Move cards
hl.bind(mod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(mod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))

-- Window management
hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))

-- Workspaces 1–5 (loop beats nine copied lines)
for i = 1, 5 do
    hl.bind(mod .. " + " .. i,         hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

-- Scroll through existing workspaces
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize with mod + LMB/RMB (plus resize_on_border above)
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Notifications (§7.4 — dunst-owned in v1)
hl.bind(mod .. " + N",         hl.dsp.exec_cmd("dunstctl set-paused toggle"))  -- do-not-disturb
hl.bind(mod .. " + SHIFT + N", hl.dsp.exec_cmd("dunstctl history-pop"))        -- recall last toast

-- Screenshot
hl.bind("Print", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))

---- MEDIA / BRIGHTNESS KEYS ----
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"),
    { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle"),
    { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set +10%"),
    { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 10%-"),
    { locked = true, repeating = true })