-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- https://wiki.hypr.land/Configuring/Basics/Autostart/
--
-- uwsm is used so hyprpolkitagent is started as systemd-services, see the hyprland-wiki

hl.on("hyprland.start", function()
    -- required for polkit access, some apps (like nextcloud-client), run on startup and
    -- try to connect to a polkit instance
    hl.exec_cmd("uwsm app -- keepassxc")

    -- usb-automount
    hl.exec_cmd("uwsm app -- udiskie")

    -- bar/fancy desktop widgets noctalia
    hl.exec_cmd("uwsm app -- noctalia")
end)
