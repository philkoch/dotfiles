-- Input, cursor and misc
-- https://wiki.hypr.land/Configuring/Basics/Variables/

hl.config({
    input = {
        kb_layout = "us,de",
        -- use caps-lock as escape key
        -- change keyboard layout on alt+space
        kb_options = "caps:escape,grp:alt_space_toggle",
        kb_rules   = "",

        -- faster key repeat
        repeat_rate  = 50,
        repeat_delay = 200,

        follow_mouse = 0,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },
    },

    cursor = {
        no_break_fs_vrr  = 1,
        min_refresh_rate = 60,
    },

    misc = {
        force_default_wallpaper = 0,    -- disable the anime mascot wallpapers
        disable_hyprland_logo   = true, -- disables the random hyprland logo / anime girl background
        vrr                     = 1,
    },
})
