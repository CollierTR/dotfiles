-- HyprEmoji integration (replaces: source = ~/.config/hypremoji/hypremoji.conf)
-- Official Lua hook: https://github.com/Musagy/hypremoji

local home = os.getenv("HOME") or ""
package.path = package.path .. ";" .. home .. "/.config/hypremoji/?.lua"

local ok, err = pcall(require, "hypremoji")
if not ok then
  -- Keep the session usable when HyprEmoji is not installed.
  -- Check hyprctl / logs after cutover if the emoji picker bind is missing.
  print("[hyprland] hypremoji not loaded: " .. tostring(err))
end
