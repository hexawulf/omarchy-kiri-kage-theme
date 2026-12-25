# kiri-kage: 霧影の番兵 (*Kirikage no Banpei*)

> "Sentinel of the Mist Shadow." A dark theme for [Omarchy](https://omarchy.org/) built on the canonical 0xWulf teal palette.

[![Listed on Omarchy Theme Marketplace](https://themes.omarchy.org/badge-logo.svg)](https://themes.omarchy.org/themes/kiri-kage)

![kiri-kage live desktop](previews/desktop.jpg)

## The story of Kirikage no Banpei

Past the last wet commuter rail of Sector Nine, the neon alleys end in cold rain and coastal fog. Down in the lower wards, kanji signs spill teal light across slick asphalt. Up on the perimeter ridge, the towers vanish behind a thick wall of sea mist.

That ridge belongs to the **霧影の番兵 (*Kirikage no Banpei*)**, the quiet watchers of the mist shadow.

Out where the power grid stops and tall grass covers the drainage banks, a lone scout stands watch in a rain-heavy olive parka. She grips the strap of her canvas pack against the cold. Half a step behind her stands Unit K-09, an older boxy bipedal sentry. Rust and saltwater scar its chipped ceramic plates, and its whip antenna pulls static from the clouds while its twin optics glow a steady `#14B8A6`. In heavy fog, sound carries wrong, and every pale reflection on wet steel could be a signal or a ghost.

Long after the lower districts go dark for the night, the scout and her sentry hold the ridge. They watch the fog line in cold rain and deep teal light.

**kiri-kage** brings that night palette to your desktop. Murky teal-black surfaces (`#0B1313`) cut glare during late sessions. Frosted pale-teal text (`#E2F2F0` and `#99F6E4`) stays sharp on dark panes, while deep shadow selections (`#134E4A`) and canonical 0xWulf teal accents (`#14B8A6`, `#0D9488`, `#5EEAD4`) mark focus.

---

## Screenshots

| Live desktop (Hyprland, Omarchy Shell, Ghostty) | Ghostty ANSI & coding view |
|---|---|
| ![kiri-kage live desktop](previews/desktop.jpg) | ![kiri-kage Ghostty coding view](previews/ghostty-coding.png) |

| Tiled workflow, menu & notification | Palette card |
|---|---|
| ![kiri-kage tiled workflow](previews/workflow-tiled.png) | ![kiri-kage palette card](previews/palette.png) |

### Intro

[![The scout and her sentry walk through the misty field](previews/intro-kirikage.webp)](backgrounds/intros/1-kirikage.mp4)

Wind moves the grass on the empty ridge. Then the scout and her sentry walk into view from the left, cross the field, and slow down until the picture becomes the wallpaper. Omarchy 4.5 and newer play [`backgrounds/intros/1-kirikage.mp4`](backgrounds/intros/1-kirikage.mp4) once, at login or when you switch to **kiri-kage**. The video is 3840x2160 and 11 seconds long.

### Animated wallpaper

[![The sentry lowers its head to the scout while the wind moves the grass](previews/loop-kirikage.webp)](backgrounds/loops/1-kirikage.mp4)

After the intro, the two rest on the ridge. Wind moves the grass and her hair, fog drifts past, and the sentry lowers its head to look at her. The loop is 3840x2160 and 7.7 seconds long. The videos have no sound. You can [turn it off or on](#turn-the-animated-wallpaper-on-or-off) with one command.

## Turn the animated wallpaper on or off

Copy one of these commands into a terminal. You do not need to download anything first.

**Off** (show the still wallpaper):

```bash
curl -fsSL https://raw.githubusercontent.com/hexawulf/omarchy-theme-extras/main/loop.sh | bash -s off
```

**On** (play the animated wallpaper again):

```bash
curl -fsSL https://raw.githubusercontent.com/hexawulf/omarchy-theme-extras/main/loop.sh | bash -s on
```

The switch works for every Omarchy theme with an animated wallpaper. It stays set after a restart, a theme change, or a theme update. The intro still plays once.

**Power use:** The animated wallpaper plays all the time, like the ones in the stock Omarchy themes. It stops behind a fullscreen window. On a desktop with a GeForce RTX 2080 Ti, the graphics card used about 90 W with the animation and about 50 W with the still wallpaper. Other graphics cards can differ. The [Omarchy manual](https://github.com/omacom/omarchy/blob/HEAD/manual/40-backgrounds.md) says that laptops on battery show the still wallpaper.

---

## Installation and activation

### 1. Install and activate the theme

Run these commands in a terminal:

```bash
omarchy theme install https://github.com/hexawulf/omarchy-kiri-kage-theme.git
omarchy theme set kiri-kage
```

You can also install from the Omarchy menu. Open **Install > Style > Theme**, paste the repository URL, and choose **Kiri Kage** under **Style > Theme** (`Super + Ctrl + Shift + Space`).

### 2. Apply the wallpaper

`omarchy theme set kiri-kage` activates `backgrounds/1-kirikage.jpg` (2688×1512) automatically. To apply the bundled wallpaper manually, run:

```bash
omarchy theme bg set ~/.config/omarchy/themes/kiri-kage/backgrounds/1-kirikage.jpg
```

### 3. Optional Hyprland window settings

For security, `omarchy theme install` ignores `.lua` files from cloned repositories. Omarchy still generates active and inactive Hyprland border colors (`#14B8A6` to `#0D9488`, inactive `#134E4A`) directly from `colors.toml`.

If you want `10px` rounding, light blur, balanced gaps, and deep teal shadows, append [`extras/hypr/looknfeel.lua`](extras/hypr/looknfeel.lua) to `~/.config/hypr/looknfeel.lua`:

```lua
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
```

Then reload Hyprland and check for config errors:

```bash
hyprctl reload && hyprctl configerrors
```

### 4. Optional Fastfetch theme

[`extras/fastfetch/`](extras/fastfetch/) holds a [Fastfetch](https://github.com/fastfetch-cli/fastfetch) layout with true-color pixel art. It shows the traveller in the green parka and the box-headed sentinel in dry grass. Pick the version that matches your terminal background.

| Dark terminal (the Omarchy default for this theme) | Light Ghostty theme (`Kirikage`, step 5) |
|---|---|
| ![Kiri-kage Fastfetch theme on a dark terminal](previews/fastfetch-dark.png) | ![Kiri-kage Fastfetch theme on the light Ghostty theme](previews/fastfetch.png) |
| `config-dark.jsonc` | `config.jsonc` |

Install the layout with the script from [omarchy-theme-extras](https://github.com/hexawulf/omarchy-theme-extras):

```bash
git clone https://github.com/hexawulf/omarchy-theme-extras.git
cd omarchy-theme-extras
./fastfetch-theme.sh install kiri-kage
```

This installs the version for a dark terminal. If you use the light Ghostty theme from step 5, add `--light`:

```bash
./fastfetch-theme.sh install kiri-kage --light
```

The script also adds an Omarchy hook. Fastfetch then uses the layout while the theme is active and returns to your own layout with other themes. It keeps a copy of your current config as `default.jsonc`. Add `--dry-run` to see the actions first.

Run `./fastfetch-theme.sh uninstall kiri-kage` to remove it. The layout needs a Nerd Font and a terminal with true color. This also works if you installed the theme from the Omarchy Marketplace.

#### Compact layout for small screens

The compact layout needs only 61 columns and 18 rows. It fits half of a 1366x768 laptop screen.

![Kiri-kage compact Fastfetch layout](previews/fastfetch-compact-dark.png)

```bash
./fastfetch-theme.sh install kiri-kage --compact
```

Add `--light` here too if you use the light Ghostty theme. To go back to the full layout, run the same command without `--compact`.

### 5. Standalone Ghostty themes (`Kirikage` and `Kirikage-Light`)

[`extras/ghostty/Kirikage`](extras/ghostty/Kirikage) is the primary dark teal theme for Ghostty (`#0B1313` canvas, `#E2F2F0` text, `#14B8A6` cursor, `#134E4A` selection), matching the dark desktop. An optional light teal variant is also included at [`extras/ghostty/Kirikage-Light`](extras/ghostty/Kirikage-Light) (`#E2F2F0` canvas, `#0B1313` text).

If you installed this theme with Omarchy, copy the theme into your Ghostty themes directory:

```bash
mkdir -p ~/.config/ghostty/themes
cp ~/.config/omarchy/themes/kiri-kage/extras/ghostty/Kirikage ~/.config/ghostty/themes/Kirikage
```

If you use Ghostty on another system, download the theme directly:

```bash
mkdir -p ~/.config/ghostty/themes
curl -fsSL https://raw.githubusercontent.com/hexawulf/omarchy-kiri-kage-theme/main/extras/ghostty/Kirikage \
  -o ~/.config/ghostty/themes/Kirikage
```

Then set `theme = Kirikage` in `~/.config/ghostty/config` (or install with `ghostty-theme.sh install kiri-kage` from [omarchy-theme-extras](https://github.com/hexawulf/omarchy-theme-extras)). Reload running Ghostty windows with `omarchy-restart-terminal` (or `Ctrl + Shift + ,` in Ghostty).

---

## Canonical 0xWulf teal palette

Every surface, border, accent, and text token uses the exact canonical 0xWulf teal hex codes. The table lists OKLCH values for reference only and leaves every canonical hex code unchanged. Primary text (`#E2F2F0`) reaches 16.29:1 WCAG contrast on `#0B1313`. Muted teal text (`#99F6E4`) reaches 14.92:1, and the primary accent (`#14B8A6`) reaches 7.55:1.

### Core tokens

| Role | Token(s) | Canonical Hex | OKLCH (Reference) | Contrast on `#0B1313` |
|---|---|---|---|---|
| Primary accent (Teal 500) | `accent`, `cyan`, `icon_mark` | `#14B8A6` | `oklch(0.704 0.1230 182.5)` | 7.55:1 |
| Active accent / light border (Teal 600) | `hyprland_active_border` end, shell borders | `#0D9488` | `oklch(0.600 0.1038 184.7)` | 5.02:1 |
| Glow / highlight / hover (Teal 300) | `bright_cyan`, bar active, hover and selected text | `#5EEAD4` | `oklch(0.855 0.1251 181.1)` | 12.71:1 |
| Dark highlight / link (Teal 400) | `splash_accent`, selected control, countdown | `#2DD4BF` | `oklch(0.785 0.1325 181.9)` | 10.10:1 |
| Deep teal shadow (Teal 900) | `selection`, `hyprland_inactive_border`, shadow tint | `#134E4A` | `oklch(0.386 0.0590 188.4)` | 1.98:1 |
| Deep teal base (Teal 700) | idle control borders, graph lows | `#0F766E` | `oklch(0.511 0.0861 186.4)` | 3.44:1 |
| Base dark background | `background`, bar (`0.80` alpha), terminal bg | `#0B1313` | `oklch(0.179 0.0121 196.1)` | 1.00:1 |
| Foreground / primary text | `foreground`, `selection_foreground` | `#E2F2F0` | `oklch(0.949 0.0171 187.9)` | 16.29:1 |
| Muted teal text | `light_foreground`, lock placeholder, menu focus | `#99F6E4` | `oklch(0.910 0.0927 180.4)` | 14.92:1 |

### Extra dark surfaces and terminal ANSI 16 colors

| Slot / Token | Name | Hex | OKLCH (Reference) | Contrast on `#0B1313` |
|---|---|---|---|---|
| `dark_background` | Recessed shadow | `#070D0D` | `oklch(0.152 0.0100 196.2)` | 1.04:1 |
| `darker_background` | Deep scrim | `#040808` | `oklch(0.128 0.0090 196.1)` | 1.07:1 |
| `lighter_background` | Elevated mist panel | `#102120` | `oklch(0.232 0.0229 190.9)` | 1.13:1 |
| Black (`0`) | Base dark teal-black | `#0B1313` | `oklch(0.179 0.0121 196.1)` | 1.00:1 |
| Bright Black (`8`) / `muted` | Fog slate | `#5F8F8B` | `oklch(0.615 0.0523 189.3)` | 5.18:1 |
| Red (`1`) | Rust crimson | `#E06C75` | `oklch(0.671 0.1448 17.0)` | 5.88:1 |
| Bright Red (`9`) | Bright rust rose | `#F48790` | `oklch(0.744 0.1329 15.6)` | 7.80:1 |
| Green (`2`) | Wet moorland emerald | `#58D178` | `oklch(0.770 0.1664 149.5)` | 9.68:1 |
| Bright Green (`10`) | Luminous emerald | `#84E69E` | `oklch(0.846 0.1373 151.1)` | 12.35:1 |
| Yellow (`3`) | Sodium fog-lamp | `#E6C07B` | `oklch(0.826 0.0974 81.6)` | 10.92:1 |
| Bright Yellow (`11`) | Pale sodium glow | `#F2D398` | `oklch(0.879 0.0831 83.1)` | 13.03:1 |
| Blue (`4`) | Glacier mist blue | `#38BDF8` | `oklch(0.754 0.1390 232.7)` | 8.78:1 |
| Bright Blue (`12`) | Pale rain blue | `#7DD3FC` | `oklch(0.828 0.1013 230.3)` | 11.28:1 |
| Magenta (`5`) | Dusk neon violet | `#A78BFA` | `oklch(0.709 0.1592 293.5)` | 6.91:1 |
| Bright Magenta (`13`) | Soft neon violet | `#C4B5FD` | `oklch(0.811 0.1013 293.6)` | 10.19:1 |
| Cyan (`6`) | Canonical Primary Teal | `#14B8A6` | `oklch(0.704 0.1230 182.5)` | 7.55:1 |
| Bright Cyan (`14`) | Canonical Teal Glow | `#5EEAD4` | `oklch(0.855 0.1251 181.1)` | 12.71:1 |
| White (`7`) | Frosted pale teal | `#E2F2F0` | `oklch(0.949 0.0171 187.9)` | 16.29:1 |
| Bright White (`15`) | Ice frost | `#F0FDFA` | `oklch(0.984 0.0142 180.7)` | 18.03:1 |

---

## What this theme ships

This repository targets the Omarchy 4.x template engine. It is a dark theme (no `light.mode` marker) and keeps code-executing files out of the root directory so `omarchy theme install` runs cleanly with no warnings.

- `colors.toml`: Dark palette (`mode = "dark"`). Omarchy generates configs from it for Hyprland borders (`#14B8A6` to `#0D9488`, inactive `#134E4A`) and terminals (foot, Ghostty, Alacritty, Kitty). It also themes Neovim, Helix, VS Code, Obsidian, Qt, GTK, Chromium, Claude, Pi, the boot splash, and the login screen.
- `shell.toml`: Omarchy Shell (Quickshell) surface overrides. Sets a translucent `#0B1313` top bar (`0.80` alpha), `#14B8A6` and `#5EEAD4` highlights for the launcher and menus, `#134E4A` selection fills, `#2DD4BF` notification countdowns, and teal lock-screen rings.
- `btop.theme`: Custom dark teal theme for `btop` CPU, memory, network, temperature, and process graphs.
- `chromium.theme`: Browser frame color that matches the top bar.
- `backgrounds/1-kirikage.jpg`: Bundled 2688×1512 sentinel wallpaper (main).
- `backgrounds/intros/1-kirikage.mp4`: 11-second intro for login and theme switch (3840x2160, 24 fps, H.264).
- `backgrounds/loops/1-kirikage.mp4`: 7.7-second animated wallpaper (3840x2160, 24 fps, H.264).
- `extras/fastfetch/`: Fastfetch layouts and pixel art for dark terminals (`config-dark.jsonc`, `logo-dark.txt`) and for the light Ghostty theme (`config.jsonc`, `logo.txt`). The `-compact` files are the versions for small screens.
- `extras/ghostty/Kirikage` and `extras/ghostty/Kirikage-Light`: Standalone dark teal Ghostty theme (`#0B1313` canvas) and optional light teal variant (`#E2F2F0` canvas).
- `extras/hypr/looknfeel.lua`: Optional Hyprland geometry snippet (`10px` rounding, balanced gaps, light blur, `#134E4A` shadows).
- `preview.png` and `previews/`: Live desktop, palette, and animated WebP previews of the intro and the loop.

---

## Author and license

Created by Erling Wulf Weinreich (0xWulf) · `dev@0xwulf.dev`  
Licensed under the [MIT License](LICENSE).

Google Veo 3.1 made the movement of the intro and the animated wallpaper at 1080p. The videos are enlarged to 4K.
