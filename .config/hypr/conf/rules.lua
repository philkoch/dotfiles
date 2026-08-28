-- Window, layer and workspace rules
-- https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- fix blackscreen on notifications in fullscreen
-- TODO: NOT COMPLETELY FIXED
hl.layer_rule({
    name    = "fix_notification_blackscreen",
    match   = { namespace = "notifications" },
    no_anim = true,
})

-- noctalia settings
hl.layer_rule({
    name         = "noctalia",
    match        = { namespace = "noctalia-background-.*$" },
    ignore_alpha = 0.5,
    blur         = true,
    blur_popups  = true,
})

-- `opacity` is a multiplier and decoration.inactive_opacity is 0.7 globally, so a
-- plain multiplier would still dim these windows when unfocused. "override" pins
-- them to fully opaque instead.
local OPAQUE = "1.0 override 1.0 override"

-- start applications always on the same workspace
hl.window_rule({ match = { class = "^(firefox)$" },                           workspace = "2" })
hl.window_rule({ match = { class = "^(org.keepassxc.KeePassXC|1password)$" }, workspace = "4" })
hl.window_rule({ match = { class = "^(freelens|yaak-app)$" },                 workspace = "5" })
hl.window_rule({ match = { class = "^(teams-for-linux|spotify)$" },           workspace = "6", opacity = OPAQUE })
hl.window_rule({ match = { class = "^(steam)$" },                             workspace = "10" })
-- steam payment authentication floating
hl.window_rule({ match = { title = "^Payment Authentication$" },              float = true })

-- special workspace and no border fullscreen for steam-games
hl.window_rule({ match = { class   = "^steam_app_\\d+$" }, workspace = "10", fullscreen = true, idle_inhibit = "always" })
hl.window_rule({ match = { xdg_tag = "^proton-game$" },    workspace = "10", fullscreen = true, idle_inhibit = "always" })
hl.window_rule({ match = { class   = "^gamescope$" },      workspace = "10", fullscreen = true, idle_inhibit = "always" })
hl.workspace_rule({ workspace = "10", no_border = true, no_rounding = true })

-- define floating windows
hl.window_rule({ match = { class = "hyprland-share-picker" },       float = true })
hl.window_rule({ match = { class = "lxqt-openssh-askpass" },        float = true })
hl.window_rule({ match = { class = "org.twosheds.iwgtk" },          float = true })
hl.window_rule({ match = { class = "^(xdg-desktop-portal-gtk)$" },  float = true, center = true, size = { 1000, 700 } })

-- PiP-player without opacity and always on top
hl.window_rule({ match = { class = "firefox", title = "Picture-in-Picture" }, float = true, pin = true, opacity = OPAQUE })
hl.window_rule({ match = { class = "firefox", title = "Library" },            float = true })
hl.window_rule({
    match   = { class = "teams-for-linux", title = "^Teams for Linux - Screen is being shared$" },
    float   = true,
    pin     = true,
    opacity = OPAQUE,
    move    = { "monitor_w-window_w-20", "20" },
})

-- Show me the Key app
-- https://github.com/AlynxZhou/showmethekey
-- To get more information about a window's class, title, XWayland status or its size,
-- you can use `hyprctl clients`. (From Hyprland Wiki)
hl.window_rule({ match = { class = "^(one.alynx.showmethekey)$" }, float = true })
hl.window_rule({ match = { class = "^(showmethekey-gtk)$" },       float = true, pin = true })
