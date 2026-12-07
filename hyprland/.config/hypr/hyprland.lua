-- CachyOS Hyprland configuration (Lua)
-- See https://wiki.hypr.land/configuring/
--
-- Module load order mirrors the legacy hyprland.conf source list.
-- Presence of this file makes Hyprland load Lua instead of hyprland.conf
-- (checked once at startup — restart Hyprland when switching formats).

require("modules.animations")
require("modules.autostart")
require("modules.decorations")
require("modules.environment")
require("modules.input")
require("modules.keybinds")
require("modules.monitors")
require("modules.variables")
require("modules.windowrules")
-- require("modules.workspacerules") -- not sourced in legacy config

require("modules.hypremoji")
