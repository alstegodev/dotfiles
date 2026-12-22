-- https://wiki.hypr.land/configuring/core/rules/window-rules/
-- Later rules override earlier ones.

-- Ignore maximize requests from apps
hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

hl.window_rule({ match = { class = ".*" }, opacity = "0.97 0.9" })

-- Fix some dragging issues with XWayland
hl.window_rule({
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_initial_focus = true,
})

require("apps.steam")
require("apps.system")
require("apps.terminals")
require("apps.browsers")
