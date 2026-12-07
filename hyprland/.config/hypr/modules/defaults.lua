-- Default programs and helpers (ported from config/defaults.conf)

local M = {
  filemanager = "dolphin",
  applauncher = "wofi",
  terminal = "alacritty",
  browser = "google-chrome-stable",
  idlehandler = "swayidle -w timeout 300 'swaylock -f -c 000000' before-sleep 'swaylock -f -c 000000'",

  shot_region = "grimblast copy area",
  shot_window = "grimblast copy active",
  shot_screen = "grimblast copy output",
}

return M
