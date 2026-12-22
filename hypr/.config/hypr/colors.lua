-- Reads the "$name = value" lines from colors.conf, which matugen generates
-- and hyprlock also uses. Returns them as a table, e.g. colors.outline
local colors = {}

local file = io.open(os.getenv("HOME") .. "/.config/hypr/colors.conf", "r")
if file then
    for line in file:lines() do
        local name, value = line:match("^%s*%$([%w_]+)%s*=%s*(.-)%s*$")
        if name then colors[name] = value end
    end
    file:close()
end

return colors
