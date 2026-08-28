-- Hyprland configuration.
-- Refer to the wiki for more information: https://wiki.hypr.land/Configuring/Start/
--
-- hyprlang (hyprland.conf) is deprecated since Hyprland 0.55. Hyprland prefers
-- hyprland.lua over hyprland.conf, so moving this file away falls back to the
-- old config.
--
-- Split into modules under conf/. Hyprland wraps every require() in its own
-- scope, so an error in one module does not take down the rest of the config.

require("conf/autostart")
require("conf/monitors")
require("conf/looks")
require("conf/input")
require("conf/rules")
require("conf/hy3")
require("conf/binds")

-- For Noctalia Color templates
-- Written to ~/.config/hypr/noctalia.lua by the noctalia theme switcher. Loaded
-- last so its colors win over general.col.* from conf/looks.lua. The pcall
-- covers the case where no theme has been applied yet and the file is absent.
hl.on("hyprland.start", function()
	hl.exec_cmd("noctalia")
end)
pcall(function()
	require("noctalia").apply_theme()
end)
