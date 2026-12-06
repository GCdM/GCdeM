-- Hyprland config. Lua is the only supported config language as of Hyprland 0.57.
-- See https://wiki.hypr.land/configuring/ for more

-- ... ......... ...
-- ...  Monitors  ...
-- ... ......... ...
-- Fallback for anything unrecognised, then the specific external monitor.
-- More specific rules must come last.
hl.monitor({ output = "", mode = "2256x1504", position = "auto", scale = 1 })
hl.monitor({ output = "desc:Dell Inc. S2725QC", mode = "3840x2160@60", position = "auto", scale = 1.5 })

-- ... ......... ...
-- ... Autostart  ...
-- ... ......... ...
-- See https://wiki.hypr.land/configuring/core/autostart/
hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("dunst")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("hyprpolkitagent")
    hl.exec_cmd("eww open status_bar")
    hl.exec_cmd("udiskie")
end)

-- ... ................... ...
-- ... Environment variables ...
-- ... ................... ...
hl.env("XCURSOR_SIZE", "24")

-- Modules are loaded with `require` and each one gets its own error scope,
-- so a broken module does not stop the rest of the config from loading.
require("hyprland.layout")
require("hyprland.input")
require("hyprland.animations")
require("hyprland.bindings")
