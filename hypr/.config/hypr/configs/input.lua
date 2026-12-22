hl.config({
    input = {
        kb_layout  = "de",
        kb_options = "compose:caps",

        follow_mouse = 1,
        sensitivity  = 0, -- -1.0 - 1.0

        touchpad = {
            natural_scroll = true,
        },
    },

    gestures = {
        workspace_swipe_distance           = 300,
        workspace_swipe_cancel_ratio       = 0.05,
        workspace_swipe_min_speed_to_force = 0,
    },
})

-- Touchpad gestures: https://wiki.hypr.land/configuring/core/binds/gestures/
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "up",         action = "fullscreen" })
hl.gesture({ fingers = 3, direction = "down",       action = "fullscreen" })
