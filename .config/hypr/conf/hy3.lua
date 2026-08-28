-- hy3: i3-like tiling layout
-- see <https://github.com/outfoxxed/hy3>
--
-- hy3 is loaded by `hyprpm reload` from conf/autostart.lua, which runs after the
-- config has been parsed once. On that first pass hl.plugin.hy3 does not exist
-- yet, so everything below is skipped; loading the plugin triggers a config
-- reload and the second pass applies it. Guard pattern per the wiki FAQ:
-- https://wiki.hypr.land/Plugins/Using-Plugins/
if hl.plugin.hy3 == nil then return end

local hy3 = hl.plugin.hy3
local mod = "SUPER"

hl.config({
    plugin = {
        hy3 = {
            tabs = {
                border_width = 1,

                -- hy3 renamed these from col.active / col.active.border / col.active.text
                -- to the colors table in hl0.55.0
                colors = {
                    active          = "rgba(33ccff20)",
                    active_border   = "rgba(33ccffee)",
                    active_text     = "rgba(ffffffff)",
                    inactive        = "rgba(30303020)",
                    inactive_border = "rgba(595959aa)",
                },
            },

            autotile = {
                enable = false,
            },
        },
    },
})

hl.bind(mod .. " + SHIFT + Q", hy3.kill_active())         -- close all windows in active node
hl.bind(mod .. " + tab",       hy3.toggle_focus_layer())
hl.bind(mod .. " + B",         hy3.make_group("h"))
hl.bind(mod .. " + V",         hy3.make_group("v"))
hl.bind(mod .. " + Z",         hy3.make_group("tab"))
hl.bind(mod .. " + A",         hy3.change_focus("raise")) -- focus parent window in addition to current window
hl.bind(mod .. " + SHIFT + A", hy3.change_focus("lower"))
hl.bind(mod .. " + W",         hy3.change_group("toggletab"))
hl.bind(mod .. " + E",         hy3.change_group("opposite"))
hl.bind(mod .. " + SHIFT + E", hy3.expand("base"))
hl.bind(mod .. " + Q",         hy3.warp_cursor())         -- moves the cursor in the middle of the active window

-- Scroll through the tabs of the hovered tab bar.
-- The old config also had `bindn = , mouse:272, hy3:focustab, mouse`; that was a
-- no-op (hy3 only accepts l/r/left/right/index as the first argument) and the Lua
-- API requires a direction or index, so it is gone. hy3 handles tab clicks itself.
hl.bind("mouse_down", hy3.focus_tab({ direction = "l", mouse = "require_hovered" }), { non_consuming = true })
hl.bind("mouse_up",   hy3.focus_tab({ direction = "r", mouse = "require_hovered" }), { non_consuming = true })

-- Show tab titles: SUPER+I keeps them shown, SUPER+O only while held.
-- Native config writes, so this no longer shells out to `hyprctl keyword`.
local function tabs_set(height, render_text)
    hl.config({ plugin = { hy3 = { tabs = { height = height, render_text = render_text } } } })
end

hl.bind(mod .. " + I", function() tabs_set(20, true) end)
hl.bind(mod .. " + O", function() tabs_set(20, true) end)
hl.bind(mod .. " + O", function() tabs_set(2, false) end, { release = true })

hl.bind(mod .. " + H",     hy3.move_focus("l"))
hl.bind(mod .. " + J",     hy3.move_focus("d"))
hl.bind(mod .. " + K",     hy3.move_focus("u"))
hl.bind(mod .. " + L",     hy3.move_focus("r"))
hl.bind(mod .. " + left",  hy3.move_focus("l"))
hl.bind(mod .. " + down",  hy3.move_focus("d"))
hl.bind(mod .. " + up",    hy3.move_focus("u"))
hl.bind(mod .. " + right", hy3.move_focus("r"))

hl.bind(mod .. " + SHIFT + H",     hy3.move_window("l", { once = true }))
hl.bind(mod .. " + SHIFT + J",     hy3.move_window("d", { once = true }))
hl.bind(mod .. " + SHIFT + K",     hy3.move_window("u", { once = true }))
hl.bind(mod .. " + SHIFT + L",     hy3.move_window("r", { once = true }))
hl.bind(mod .. " + SHIFT + left",  hy3.move_window("l", { once = true }))
hl.bind(mod .. " + SHIFT + down",  hy3.move_window("d", { once = true }))
hl.bind(mod .. " + SHIFT + up",    hy3.move_window("u", { once = true }))
hl.bind(mod .. " + SHIFT + right", hy3.move_window("r", { once = true }))
