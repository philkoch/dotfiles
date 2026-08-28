-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- https://wiki.hypr.land/Configuring/Basics/Autostart/
--
-- uwsm is used so hyprpolkitagent is started as systemd-services, see the hyprland-wiki

hl.on("hyprland.start", function()
    -- loads hy3; this triggers a config reload, which is when conf/hy3.lua takes effect
    hl.exec_cmd("hyprpm reload -n")

    -- required for polkit access, some apps (like nextcloud-client), run on startup and
    -- try to connect to a polkit instance
    hl.exec_cmd("uwsm app -- keepassxc")

    -- usb-automount
    hl.exec_cmd("uwsm app -- udiskie")

    -- bar/fancy desktop widgets noctalia
    hl.exec_cmd("uwsm app -- qs -c noctalia-shell")
end)
