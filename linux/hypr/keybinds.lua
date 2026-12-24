local programs = require("programs")

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "ALT" -- Sets "Windows" key as main modifier

-- closeWindowBind:set_enabled(false)
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close(), { description = "Close window" })

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(programs.terminal), { description = "Terminal" })
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"), { description = "Log out" })
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle floating" })
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(programs.menu), { description = "App launcher" })
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo(), { description = "Toggle pseudotile" })
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"), { description = "Toggle split direction" })

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }), { description = "Focus left" })
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }), { description = "Focus right" })
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }), { description = "Focus up" })
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }), { description = "Focus down" })

-- Alt + Shift + [ / ] -> focus Hyprland window left / right
hl.bind(mainMod .. " + SHIFT + bracketleft",  hl.dsp.focus({ direction = "left" }), { description = "Focus left" })
hl.bind(mainMod .. " + SHIFT + bracketright", hl.dsp.focus({ direction = "right" }), { description = "Focus right" })

-- Switch workspaces with mainMod + SHIFT + [0-9]
-- Move active window to a workspace with mainMod + CTRL + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.focus({ workspace = i}), { description = "Go to workspace " .. i })
    hl.bind(mainMod .. " + CTRL + " .. key,      hl.dsp.window.move({ workspace = i }), { description = "Move window to workspace " .. i })
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"), { description = "Toggle scratchpad" })
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }), { description = "Move window to scratchpad" })

local barPanel = "qs -p " .. os.getenv("HOME") .. "/.local/share/hyprsimple/default/quickshell ipc call bar toggle "
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd(barPanel .. "themes"), { description = "Theme picker" })
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(barPanel .. "wallpapers"), { description = "Wallpaper picker" })
hl.bind("SUPER + slash", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/show-keybindings.sh"), { description = "Show keybindings" })

hl.bind("SUPER + D", hl.dsp.exec_cmd("/usr/lib/hyprwhspr/config/hyprland/hyprwhspr-tray.sh record"), { description = "Speech-to-text" })

local screenshot = "hyprshot -o " .. os.getenv("HOME") .. "/screenshots -m "
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd(screenshot .. "region"), { description = "Screenshot region" })
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd(screenshot .. "window"), { description = "Screenshot window" })
hl.bind("Print",             hl.dsp.exec_cmd(screenshot .. "output -m active"), { description = "Screenshot screen" })

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { description = "Next workspace" })
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }), { description = "Previous workspace" })

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true, description = "Drag window" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window" })

