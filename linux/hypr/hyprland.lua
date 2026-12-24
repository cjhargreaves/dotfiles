local programs = require("programs")

------- monitors ----------------------

hl.monitor({
    output   = "DP-2",
    mode     = "2560x1440@144",
    position = "0x0",
    scale    = "1",
})

hl.monitor({
    output   = "DP-1",
    mode     = "2560x1440@144",
    position = "2560x0",
    scale    = "1",
})

---------------------------------------


------- environment -------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

---------------------------------------


------- autostart ---------------------

hl.on("hyprland.start", function()
    hl.exec_cmd(programs.terminal)
    hl.exec_cmd(programs.browser)
    hl.exec_cmd(programs.wallpaper)
    local bar = os.getenv("HOME") .. "/.config/quickshell/bar"
    hl.exec_cmd("env QML_IMPORT_PATH=" .. bar .. " qs -p " .. bar)
    hl.exec_cmd("qs -p " .. os.getenv("HOME") .. "/.config/quickshell/dictation")
end)

---------------------------------------


------- misc --------------------------

hl.config({
    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo   = false,
    },
})

---------------------------------------


------- input -------------------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0,

        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})

---------------------------------------


------- other files -------------------

require("looks")
require("keybinds")
require("rules")

---------------------------------------


------- theme -------------------------

local theme_path = os.getenv("HOME") .. "/.config/hypr/theme-active.lua"
local theme_file = io.open(theme_path, "r")
if theme_file then
  theme_file:close()
  dofile(theme_path)
end

---------------------------------------


------- border color ------------------

hl.config({ general = { col = { active_border = "rgb(908caa)" } } })

---------------------------------------
