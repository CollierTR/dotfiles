-- Monitor configuration (ported from config/monitor.conf)

-- Fallback for any unspecified output
hl.monitor({
  output = "",
  mode = "preferred",
  position = "auto",
  scale = 1,
})

-- Built-in laptop panel
hl.monitor({
  output = "eDP-1",
  mode = "1920x1080@60.02",
  position = "0x0",
  scale = 1,
})

-- MSI monitor (DP-5), mirrored to laptop
hl.monitor({
  output = "DP-5",
  mode = "1920x1080@144",
  position = "1920x0",
  scale = 1,
  mirror = "eDP-1",
})

-- MSI monitor (DP-6), mirrored to laptop
hl.monitor({
  output = "DP-6",
  mode = "1920x1080@144",
  position = "1920x0",
  scale = 1,
  mirror = "eDP-1",
})

-- TV (disabled)
hl.monitor({
  output = "DP-3",
  disabled = true,
  mode = "1920x1080@60",
  position = "2840x0",
  scale = 1,
})

-- Vertical monitor (commented out in legacy config)
-- hl.monitor({
--   output = "DP-5",
--   mode = "1680x1050@60",
--   position = "3840x0",
--   scale = 1,
--   transform = 1,
-- })

-- Lid switch binds (disabled in legacy config)
-- hl.bind("", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/lidclosed"), { locked = true }) -- switch:on
-- hl.bind("", hl.dsp.exec_cmd('hyprctl keyword monitor "eDP-1, enable"'), { locked = true }) -- switch:off
