-- https://wiki.hypr.land/configuring/core/binds/
local dsp  = hl.dsp
local exec = hl.dsp.exec_cmd

local terminal    = "uwsm app -- kitty"
local fileManager = "uwsm app -- nautilus"
local menu        = "uwsm app -- rofi -show drun"
local hyprpicker  = "uwsm app -- hyprpicker -a"

local scripts    = "~/.config/hypr/scripts/"
local browser    = scripts .. "launch-browser.sh"
local waybar     = scripts .. "wbrestart.sh"
local wppicker   = scripts .. "wppicker.sh"
local screenshot = scripts .. "screenshot.sh"

local mod = "SUPER"

-- Applications
hl.bind(mod .. " + Return",         exec(terminal))
hl.bind(mod .. " + SHIFT + Return", exec(terminal, { float = true, size = "800 550" }))
hl.bind(mod .. " + E",              exec(fileManager))
hl.bind(mod .. " + D",              exec(menu))
hl.bind(mod .. " + R",              exec(waybar))
hl.bind(mod .. " + B",              exec(browser))
hl.bind(mod .. " + SHIFT + B",      exec(browser .. " --private"))
hl.bind(mod .. " + L",              exec("hyprlock"))
hl.bind(mod .. " + W",              exec(wppicker))
hl.bind(mod .. " + S",              exec(screenshot))
hl.bind(mod .. " + C",              exec(hyprpicker))

-- Windows
hl.bind(mod .. " + Q",     dsp.window.close())
hl.bind(mod .. " + Space", dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + V",     dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + P",     dsp.window.pseudo())
hl.bind(mod .. " + J",     dsp.layout("togglesplit")) -- dwindle only
hl.bind(mod .. " + F",     dsp.window.fullscreen())
hl.bind("CTRL + ALT + Delete", dsp.exit()) -- exit Hyprland

-- Arrow keys: focus / move (CTRL) / resize (SHIFT)
local resizeBy = {
    left  = { -50, 0 },
    right = { 50, 0 },
    up    = { 0, -50 },
    down  = { 0, 50 },
}
for dir, by in pairs(resizeBy) do
    hl.bind(mod .. " + " .. dir,         dsp.focus({ direction = dir }))
    hl.bind(mod .. " + CTRL + " .. dir,  dsp.window.move({ direction = dir }))
    hl.bind(mod .. " + SHIFT + " .. dir, dsp.window.resize({ x = by[1], y = by[2], relative = true }), { repeating = true })
end

-- Workspaces: switch with [0-9], move the active window with SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mod .. " + " .. key,         dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. key, dsp.window.move({ workspace = i }))
end

-- Scroll through existing workspaces
hl.bind(mod .. " + mouse_down", dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up",   dsp.focus({ workspace = "e-1" }))

-- Move/resize windows by dragging with LMB/RMB
hl.bind(mod .. " + mouse:272", dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", dsp.window.resize(), { mouse = true })

-- Volume and brightness
local held = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume",  exec("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), held)
hl.bind("XF86AudioLowerVolume",  exec("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), held)
hl.bind("XF86AudioMute",         exec("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), held)
hl.bind("XF86AudioMicMute",      exec("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), held)
hl.bind("XF86MonBrightnessUp",   exec("brightnessctl s 10%+"), held)
hl.bind("XF86MonBrightnessDown", exec("brightnessctl s 10%-"), held)

-- Media keys (requires playerctl)
local locked = { locked = true }
hl.bind("XF86AudioNext",  exec("playerctl next"), locked)
hl.bind("XF86AudioPause", exec("playerctl play-pause"), locked)
hl.bind("XF86AudioPlay",  exec("playerctl play-pause"), locked)
hl.bind("XF86AudioPrev",  exec("playerctl previous"), locked)

hl.bind("switch:Lid Switch", exec("systemctl suspend"), locked)
