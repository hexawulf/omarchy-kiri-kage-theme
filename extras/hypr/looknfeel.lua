-- kiri-kage (霧影の番兵): optional Hyprland window geometry and teal shadow profile
-- Append to ~/.config/hypr/looknfeel.lua, then run: hyprctl reload && hyprctl configerrors
-- Omarchy generates active and inactive border gradients from colors.toml.
hl.config({
  general = {
    gaps_in = 6,
    gaps_out = 12,
  },
  decoration = {
    rounding = 10,
    blur = {
      enabled = true,
      size = 5,
      passes = 2,
      vibrancy = 0.16,
    },
    shadow = {
      enabled = true,
      range = 22,
      render_power = 3,
      color = "rgba(134e4a66)",
      color_inactive = "rgba(070d0d44)",
    },
  },
})
