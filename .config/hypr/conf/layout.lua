-- Tiling: dwindle layout, native groups as tabs
-- https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/
-- https://wiki.hypr.land/Configuring/Basics/Variables/
--
-- Replaces the hy3 plugin. Tab bar colors come from noctalia.lua (group.groupbar.col.*).

local mod = "SUPER"

hl.config({
    dwindle = {
        force_split                  = 2,    -- new windows open right of / below the active one, like i3
        preserve_split               = true, -- keep the split directions set by B/V/E instead of re-deriving them
        permanent_direction_override = true, -- the B/V direction stays on its workspace until changed
    },
    binds = {
        movefocus_cycles_groupfirst = true, -- left/right move through the tabs before leaving the group
    },
    group = {
        groupbar = {
            render_titles = false,
            -- height only counts while titles are shown, without them the bar is just the indicator line
            height        = 20,
            font_size     = 12,
        },
    },
})

hl.bind(mod .. " + SHIFT + Q", hl.dsp.window.close())

-- B/V direction per workspace id. dwindle overwrites the direction itself when a window moves
-- next to a single neighbour, so window moves clear it and restore this one afterwards.
-- shortcut: lost on config reload, the next window move then clears B/V until pressed again
local preselected = {}

local function active_workspace_id()
    local ws = hl.get_active_workspace()
    return ws and ws.id
end

local function preselect(dir)
    local id = active_workspace_id()
    if id then preselected[id] = dir end
    hl.dispatch(hl.dsp.layout("preselect " .. dir))
end

local function move_window(dir)
    hl.dispatch(hl.dsp.layout("preselect none"))
    -- group_aware: moves into a group in that direction, a grouped window leaves its group
    hl.dispatch(hl.dsp.window.move({ direction = dir, group_aware = true }))
    hl.dispatch(hl.dsp.layout("preselect " .. (preselected[active_workspace_id()] or "none")))
end

hl.bind(mod .. " + B", function() preselect("r") end)
hl.bind(mod .. " + V", function() preselect("d") end)
hl.bind(mod .. " + E", hl.dsp.layout("togglesplit"))
hl.bind(mod .. " + Z", hl.dsp.group.toggle())
hl.bind(mod .. " + W", hl.dsp.group.toggle())

-- move the cursor to the middle of the active window
hl.bind(mod .. " + Q", function()
    local w = hl.get_active_window()
    if not w then return end
    hl.dispatch(hl.dsp.cursor.move({ x = w.at.x + w.size.x / 2, y = w.at.y + w.size.y / 2 }))
end)

-- Show tab titles: SUPER+I keeps them shown, SUPER+O only while held.
local function show_titles(shown)
    hl.config({ group = { groupbar = { render_titles = shown } } })
end

hl.bind(mod .. " + I", function() show_titles(true) end)
hl.bind(mod .. " + O", function() show_titles(true) end)
hl.bind(mod .. " + O", function() show_titles(false) end, { release = true })

local directions = {
    H = "left", J = "down", K = "up", L = "right",
    left = "left", down = "down", up = "up", right = "right",
}
for key, dir in pairs(directions) do
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ direction = dir }))
    hl.bind(mod .. " + SHIFT + " .. key, function() move_window(dir) end)
end
