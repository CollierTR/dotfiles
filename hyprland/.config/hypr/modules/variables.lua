-- Look-and-feel / input / layout variables (ported from config/variables.conf + input.conf)

local colors = require("modules.colors")

hl.config({
  general = {
    gaps_in = 3,
    gaps_out = 5,
    border_size = 3,
    layout = "dwindle",

    col = {
      active_border = colors.cachylgreen,
      inactive_border = colors.cachymblue,
    },

    snap = {
      enabled = true,
    },
  },

  -- Gestures broke after an update in the legacy config; left disabled.
  -- gestures = {
  --   workspace_swipe = true,
  --   workspace_swipe_fingers = 4,
  --   workspace_swipe_distance = 250,
  --   workspace_swipe_min_speed_to_force = 15,
  --   workspace_swipe_create_new = false,
  -- },

  group = {
    col = {
      border_active = colors.cachydgreen,
      border_inactive = colors.cachylgreen,
      border_locked_active = colors.cachymgreen,
      border_locked_inactive = colors.cachydblue,
    },

    groupbar = {
      font_family = "Fira Sans",
      text_color = colors.cachydblue,
      col = {
        active = colors.cachydgreen,
        inactive = colors.cachylgreen,
        locked_active = colors.cachymgreen,
        locked_inactive = colors.cachydblue,
      },
    },
  },

  misc = {
    font_family = "Fira Sans",
    splash_font_family = "Fira Sans",
    disable_hyprland_logo = true,
    background_color = colors.cachydblue,
    enable_swallow = true,
    swallow_regex = "^(nautilus|nemo|thunar|btrfs-assistant.)$",
    focus_on_activate = true,
    vrr = 2,
    col = {
      splash = colors.cachylgreen,
    },
  },

  render = {
    -- Legacy had `true`; Lua API uses int: 0 off, 1 on, 2 auto
    direct_scanout = 1,
  },

  dwindle = {
    special_scale_factor = 0.8,
    preserve_split = true,
  },

  master = {
    new_status = "master",
    special_scale_factor = 0.8,
  },

  binds = {
    allow_workspace_cycles = true,
    workspace_back_and_forth = 1,
    workspace_center_on = 1,
    movefocus_cycles_fullscreen = true,
    window_direction_monitor_fallback = true,
  },
})
