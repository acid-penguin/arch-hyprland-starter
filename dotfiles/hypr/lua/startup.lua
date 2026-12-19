-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:

local programs = require("lua.programs")

hl.on("hyprland.start", function ()
   hl.exec_cmd(programs.terminal)
   hl.exec_cmd("waybar")
   hl.exec_cmd(programs.wallpaper)
   hl.exec_cmd(programs.hypridle)

--   hl.exec_cmd("nm-applet")
end)
