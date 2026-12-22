-- https://wiki.hypr.land/configuring/core/rules/layer-rules/
for _, namespace in ipairs({ "waybar", "swaync-control-center", "swaync-notification-window" }) do
    hl.layer_rule({ match = { namespace = namespace }, blur = true, ignore_alpha = 0.5 })
end

-- No animation on the screenshot selection overlay
hl.layer_rule({ match = { namespace = "selection" }, no_anim = true })
