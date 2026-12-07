-- Keybinds (ported from config/keybinds.conf)
-- See https://wiki.hypr.land/configuring/core/binds/

local defaults = require("modules.defaults")

local mainMod = "SUPER"

-- Apps / window basics
hl.bind(
  mainMod .. " + Return",
  hl.dsp.exec_cmd(defaults.terminal),
  { description = "Opens your preferred terminal emulator ($terminal)" }
)
hl.bind(
  mainMod .. " + E",
  hl.dsp.exec_cmd(defaults.filemanager),
  { description = "Opens your preferred filemanager ($filemanager)" }
)
hl.bind(
  mainMod .. " + P",
  hl.dsp.window.close(),
  { description = "Closes (not kill) current window" }
)
hl.bind(
  mainMod .. " + SHIFT + M",
  hl.dsp.exec_cmd('loginctl terminate-user ""'),
  { description = "Exits Hyprland by terminating the user sessions" }
)
hl.bind(
  mainMod .. " + B",
  hl.dsp.exec_cmd(defaults.browser),
  { description = "Opens the defualy browser" }
)
hl.bind(
  mainMod .. " + V",
  hl.dsp.window.float({ action = "toggle" }),
  { description = "Switches current window between floating and tiling mode" }
)
hl.bind(
  mainMod .. " + SPACE",
  hl.dsp.exec_cmd(defaults.applauncher),
  { description = "Runs your application launcher" }
)
hl.bind(
  mainMod .. " + F",
  hl.dsp.window.fullscreen(),
  { description = "Toggles current window fullscreen mode" }
)
hl.bind(
  mainMod .. " + Y",
  hl.dsp.window.pin(),
  { description = "Pin current window (shows on all workspaces)" }
)
hl.bind(mainMod .. " + Y", hl.dsp.layout("togglesplit")) -- Toggle split mode (dwindle)
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("spotify"), { description = "Opens Spotify" })
hl.bind(
  mainMod .. " + T",
  hl.dsp.exec_cmd(defaults.browser .. " --new-window --app=https://app.todoist.com/app/today"),
  { description = "Opens Todoist in App Mode" }
)
hl.bind(
  mainMod .. " + X",
  hl.dsp.exec_cmd(defaults.browser .. " --new-window --app=https://excalidraw.com/"),
  { description = "Opens Excalidrw in App Mode" }
)
hl.bind(
  mainMod .. " + C",
  hl.dsp.exec_cmd(defaults.browser .. " --new-window --app=https://calendar.google.com/calendar/u/0/r/day"),
  { description = "Opens Google Calendar in App Mode" }
)
hl.bind(
  mainMod .. " + A",
  hl.dsp.exec_cmd(defaults.browser .. " --new-window --app=https://chatgpt.com/"),
  { description = "Opens Chatgpt in App Mode" }
)
hl.bind("SUPER + W", hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))

-- Screenshots (grimblast)
hl.bind(
  "Print",
  hl.dsp.exec_cmd(defaults.shot_region),
  { description = "Creates a screenshot of an area" }
)
hl.bind(
  "CTRL + Print",
  hl.dsp.exec_cmd(defaults.shot_window),
  { description = "Creates a screenshot of the active window" }
)
hl.bind(
  "ALT + Print",
  hl.dsp.exec_cmd(defaults.shot_screen),
  { description = "Creates a screenshot of the active display" }
)

-- Hyprshot ($ALT was undefined in legacy; use ALT)
hl.bind("ALT + W", hl.dsp.exec_cmd("hyprshot -m window"))
hl.bind("ALT + A", hl.dsp.exec_cmd("hyprshot -m output"))
hl.bind("ALT + S", hl.dsp.exec_cmd("hyprshot -m region"))

-- Hyprpicker
hl.bind("ALT + C", hl.dsp.exec_cmd("hyprpicker -a"))

-- Grouping
hl.bind(
  mainMod .. " + K",
  hl.dsp.group.toggle(),
  { description = "Toggles current window group mode (ungroup all related)" }
)
hl.bind(
  mainMod .. " + Tab",
  hl.dsp.group.next(),
  { description = "Switches to the next window in the group" }
)

-- Toggle gaps
hl.bind(mainMod .. " + SHIFT + G", function()
  hl.config({ general = { gaps_out = 5, gaps_in = 3 } })
end, { description = "Set CachyOS default gaps" })
hl.bind(mainMod .. " + G", function()
  hl.config({ general = { gaps_out = 0, gaps_in = 0 } })
end, { description = "Remove gaps between window" })

-- Volume (legacy bindel → locked + repeating)
local volume_up =
  [[pactl set-sink-volume @DEFAULT_SINK@ +5% && pactl get-sink-volume @DEFAULT_SINK@ | grep -oP '\d+(?=%)' | awk '{if($1>100) system("pactl set-sink-volume @DEFAULT_SINK@ 100%")}' && pactl get-sink-volume @DEFAULT_SINK@ | grep -oP '\d+(?=%)' | awk '{print $1}' | head -1 > /tmp/$HYPRLAND_INSTANCE_SIGNATURE.wob]]
local volume_down =
  [[pactl set-sink-volume @DEFAULT_SINK@ -5% && pactl get-sink-volume @DEFAULT_SINK@ | grep -oP '\d+(?=%)' | awk '{print $1}' | head -1 > /tmp/$HYPRLAND_INSTANCE_SIGNATURE.wob]]
local volume_mute =
  [[amixer sset Master toggle | sed -En '/\[on\]/ s/.*\[([0-9]+)%\].*/\1/ p; /\[off\]/ s/.*/0/p' | head -1 > /tmp/$HYPRLAND_INSTANCE_SIGNATURE.wob]]

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(volume_up), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(volume_down), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(volume_mute), { locked = true, repeating = true })

-- Playback
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { description = "Toggles play/pause" })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { description = "Next track" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { description = "Previous track" })

-- Brightness
hl.bind(
  "XF86MonBrightnessUp",
  hl.dsp.exec_cmd("brightnessctl s +5%"),
  { locked = true, repeating = true }
)
hl.bind(
  "XF86MonBrightnessDown",
  hl.dsp.exec_cmd("brightnessctl s 5%-"),
  { locked = true, repeating = true }
)

hl.bind(
  mainMod .. " + O",
  hl.dsp.exec_cmd("killall -SIGUSR2 waybar"),
  { description = "Reload/restarts Waybar" }
)

-- Window move / focus
hl.bind(
  mainMod .. " + SHIFT + H",
  hl.dsp.window.move({ direction = "left" }),
  { description = "Move active window to the left" }
)
hl.bind(
  mainMod .. " + SHIFT + L",
  hl.dsp.window.move({ direction = "right" }),
  { description = "Move active window to the right" }
)
hl.bind(
  mainMod .. " + SHIFT + K",
  hl.dsp.window.move({ direction = "up" }),
  { description = "Move active window upwards" }
)
hl.bind(
  mainMod .. " + SHIFT + J",
  hl.dsp.window.move({ direction = "down" }),
  { description = "Move active window downwards" }
)
hl.bind(
  mainMod .. " + H",
  hl.dsp.focus({ direction = "left" }),
  { description = "Move focus to the left" }
)
hl.bind(
  mainMod .. " + L",
  hl.dsp.focus({ direction = "right" }),
  { description = "Move focus to the right" }
)
hl.bind(
  mainMod .. " + K",
  hl.dsp.focus({ direction = "up" }),
  { description = "Move focus upwards" }
)
hl.bind(
  mainMod .. " + J",
  hl.dsp.focus({ direction = "down" }),
  { description = "Move focus downwards" }
)

-- Previous workspace
hl.bind("SUPER + Tab", hl.dsp.focus({ workspace = "previous" }))

-- Resize submap
hl.bind(
  mainMod .. " + R",
  hl.dsp.submap("resize"),
  { description = "Activates window resizing mode" }
)

hl.define_submap("resize", function()
  hl.bind(
    "right",
    hl.dsp.window.resize({ x = 15, y = 0, relative = true }),
    { description = "Resize to the right (resizing mode)" }
  )
  hl.bind(
    "left",
    hl.dsp.window.resize({ x = -15, y = 0, relative = true }),
    { description = "Resize to the left (resizing mode)" }
  )
  hl.bind(
    "up",
    hl.dsp.window.resize({ x = 0, y = -15, relative = true }),
    { description = "Resize upwards (resizing mode)" }
  )
  hl.bind(
    "down",
    hl.dsp.window.resize({ x = 0, y = 15, relative = true }),
    { description = "Resize downwards (resizing mode)" }
  )
  hl.bind(
    "l",
    hl.dsp.window.resize({ x = 15, y = 0, relative = true }),
    { description = "Resize to the right (resizing mode)" }
  )
  hl.bind(
    "h",
    hl.dsp.window.resize({ x = -15, y = 0, relative = true }),
    { description = "Resize to the left (resizing mode)" }
  )
  hl.bind(
    "k",
    hl.dsp.window.resize({ x = 0, y = -15, relative = true }),
    { description = "Resize upwards (resizing mode)" }
  )
  hl.bind(
    "j",
    hl.dsp.window.resize({ x = 0, y = 15, relative = true }),
    { description = "Resize downwards (resizing mode)" }
  )
  hl.bind(
    "Escape",
    hl.dsp.submap("reset"),
    { description = "Ends window resizing mode" }
  )
end)

-- Quick resize (mainMod + CTRL + SHIFT)
hl.bind(
  mainMod .. " + CTRL + SHIFT + right",
  hl.dsp.window.resize({ x = 15, y = 0, relative = true }),
  { description = "Resize to the right" }
)
hl.bind(
  mainMod .. " + CTRL + SHIFT + left",
  hl.dsp.window.resize({ x = -15, y = 0, relative = true }),
  { description = "Resize to the left" }
)
hl.bind(
  mainMod .. " + CTRL + SHIFT + up",
  hl.dsp.window.resize({ x = 0, y = -15, relative = true }),
  { description = "Resize upwards" }
)
hl.bind(
  mainMod .. " + CTRL + SHIFT + down",
  hl.dsp.window.resize({ x = 0, y = 15, relative = true }),
  { description = "Resize downwards" }
)
hl.bind(
  mainMod .. " + CTRL + SHIFT + l",
  hl.dsp.window.resize({ x = 15, y = 0, relative = true }),
  { description = "Resize to the right" }
)
hl.bind(
  mainMod .. " + CTRL + SHIFT + h",
  hl.dsp.window.resize({ x = -15, y = 0, relative = true }),
  { description = "Resize to the left" }
)
hl.bind(
  mainMod .. " + CTRL + SHIFT + k",
  hl.dsp.window.resize({ x = 0, y = -15, relative = true }),
  { description = "Resize upwards" }
)
hl.bind(
  mainMod .. " + CTRL + SHIFT + j",
  hl.dsp.window.resize({ x = 0, y = 15, relative = true }),
  { description = "Resize downwards" }
)

-- Mouse move / resize
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })

-- Move window to workspace and follow
for i = 1, 10 do
  local key = i % 10
  hl.bind(
    mainMod .. " + CTRL + " .. key,
    hl.dsp.window.move({ workspace = i, follow = true }),
    { description = "Move window and switch to workspace " .. i }
  )
end
hl.bind(
  mainMod .. " + CTRL + left",
  hl.dsp.window.move({ workspace = "-1", follow = true }),
  { description = "Move window and switch to the next workspace" }
)
hl.bind(
  mainMod .. " + CTRL + right",
  hl.dsp.window.move({ workspace = "+1", follow = true }),
  { description = "Move window and switch to the previous workspace" }
)

-- Move window silently
for i = 1, 10 do
  local key = i % 10
  hl.bind(
    mainMod .. " + SHIFT + " .. key,
    hl.dsp.window.move({ workspace = i, follow = false }),
    { description = "Move window silently to workspace " .. i }
  )
end

-- Switch workspaces
for i = 1, 10 do
  local key = i % 10
  hl.bind(
    mainMod .. " + " .. key,
    hl.dsp.focus({ workspace = i }),
    { description = "Switch to workspace " .. i }
  )
  hl.bind(
    "CTRL + " .. key,
    hl.dsp.focus({ workspace = i }),
    { description = "Switch to workspace " .. i }
  )
end

-- Scroll workspaces
hl.bind(
  mainMod .. " + mouse_down",
  hl.dsp.focus({ workspace = "e+1" }),
  { description = "Scroll through workspaces incrementally" }
)
hl.bind(
  mainMod .. " + mouse_up",
  hl.dsp.focus({ workspace = "e-1" }),
  { description = "Scroll through workspaces decrementally" }
)
hl.bind(
  mainMod .. " + slash",
  hl.dsp.focus({ workspace = "previous" }),
  { description = "Switch to the previous workspace" }
)

-- Special workspaces / scratchpads
hl.bind(
  mainMod .. " + minus",
  hl.dsp.window.move({ workspace = "special:special", follow = true }),
  { description = "Move active window to Special workspace" }
)
hl.bind(
  mainMod .. " + equal",
  hl.dsp.workspace.toggle_special("special"),
  { description = "Toggles the Special workspace" }
)
hl.bind(
  mainMod .. " + F1",
  hl.dsp.workspace.toggle_special("scratchpad"),
  { description = "Call special workspace scratchpad" }
)
hl.bind(
  mainMod .. " + ALT + SHIFT + F1",
  hl.dsp.window.move({ workspace = "special:scratchpad", follow = false }),
  { description = "Move active window to special workspace scratchpad" }
)
