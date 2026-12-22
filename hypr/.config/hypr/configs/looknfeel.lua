local colors = require("colors")

-- https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    general = {
        gaps_in     = 2,
        gaps_out    = 10,
        border_size = 1,

        col = {
            -- fallbacks apply if colors.conf is missing
            active_border   = colors.outline or "rgba(899294ff)",
            inactive_border = colors.outline_variant or "rgba(3f484aff)",
        },

        resize_on_border = true,
        allow_tearing    = false,
        layout           = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        active_opacity     = 0.9,
        inactive_opacity   = 0.7,
        fullscreen_opacity = 1,

        blur = {
            enabled           = true,
            size              = 3,
            passes            = 5,
            new_optimizations = true,
            ignore_opacity    = true,
            xray              = false,
            popups            = true,
        },

        shadow = {
            enabled      = true,
            range        = 15,
            render_power = 4, -- maximum allowed
            color        = "rgba(0,0,0,.5)",
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
        force_split    = 2, -- Always split on the right
    },

    master = {
        new_status = "master",
    },

    misc = {
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        focus_on_activate        = true,
        anr_missed_pings         = 3,
    },
})

-- https://wiki.hypr.land/configuring/core/animations/
hl.curve("fluid",        { type = "bezier", points = { {0.15, 0.85}, {0.25, 1} } })
hl.curve("snappy",       { type = "bezier", points = { {0.3, 1},     {0.4, 1}  } })
hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1},    {0.32, 1} } })

hl.animation({ leaf = "global",           enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "windows",          enabled = true, speed = 3,    bezier = "fluid",  style = "popin 5%" })
hl.animation({ leaf = "windowsOut",       enabled = true, speed = 2.5,  bezier = "snappy" })
hl.animation({ leaf = "layers",           enabled = true, speed = 2,    bezier = "snappy", style = "popin 70%" })
hl.animation({ leaf = "fade",             enabled = true, speed = 4,    bezier = "snappy" })
hl.animation({ leaf = "border",           enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "workspaces",       enabled = true, speed = 1.7,  bezier = "snappy", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 4,    bezier = "fluid",  style = "slidefadevert -35%" })
