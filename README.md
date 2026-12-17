# kiri-kage — 霧影の番兵 (*Kirikage no Banpei*)

> *"Sentinel of the Mist Shadow"* — a dark cyberpunk-mist theme for [Omarchy](https://omarchy.org/), strictly anchored on the canonical **0xWulf** teal palette.

![kiri-kage desktop and palette preview](preview.png)

## The Story of *Kirikage no Banpei*

Beyond the last drenched commuter rail of Sector Nine, the neon alleys dissolve into cold rain and wet coastal fog. Down in the lower wards, flickering kanji signage bleeds fractured teal light across oil-slicked asphalt; up on the perimeter ridge, the towers disappear altogether behind a wall of luminous sea-mist.

That ridge belongs to the **霧影の番兵 (*Kirikage no Banpei*)** — the silent watchers of the mist shadow.

Out where the grid ends and wild sedge reclaims the drainage embankments, a lone scout stands watch in a rain-heavy olive parka, rifle resting quiet across her coat. Half a pace behind her rises Unit K-09: an older boxy bipedal sentry whose chipped ceramic plating is scarred with oxidized iron and saltwater rust, its whip antenna drinking static from the storm clouds while its twin optic rings glow a steady, unmistakable `#14B8A6`. Neither speaks. In the mist, sound travels wrong, and every reflection on wet steel is either a signal or a ghost.

Long after the lower districts blink out for the night, the sentinel and her scout hold the perimeter—eyes trained on the fog line, waiting for whatever crosses out of the static, bathed in cold rain and deep murky teal light.

**kiri-kage** brings that quiet vigilance to your Omarchy desktop: murky teal-black surfaces (`#0B1313`) that let focus settle without harsh glare, frosted pale-teal typography (`#E2F2F0` / `#99F6E4`) for effortless night legibility, deep shadow selections (`#134E4A`), and glowing canonical `0xWulf` teal borders and highlights (`#14B8A6` → `#0D9488`, hover `#5EEAD4`).

---

## Installation & Activation

### 1. Install & Activate the Theme (Recommended)

```bash
omarchy theme install https://github.com/hexawulf/omarchy-kiri-kage-theme.git
omarchy theme set kiri-kage
```

Or via the Omarchy menu: **Install → Style → Theme**, paste the repository URL, then select **Kiri Kage** under **Style → Theme** (`Super + Ctrl + Shift + Space`).

### 2. Wallpaper

`backgrounds/1-kirikage.jpg` (2720×1530) is bundled and activated automatically by `omarchy theme set kiri-kage`. To re-select or point Omarchy at a custom copy manually:

```bash
omarchy theme bg set ~/.config/omarchy/themes/kiri-kage/backgrounds/1-kirikage.jpg
```

### 3. Optional Hyprland Window Metrics (Rounding, Blur & Deep Teal Shadows)

For security, `omarchy theme install` ignores `.lua` files from cloned repositories and generates active/inactive Hyprland window border colors (`#14B8A6` → `#0D9488`, inactive `#134E4A`) automatically from `colors.toml`. To pair **kiri-kage** with its intended `10px` rounding, subtle atmospheric blur, balanced gaps, and deep teal shadows, append [`extras/hypr/looknfeel.lua`](extras/hypr/looknfeel.lua) to `~/.config/hypr/looknfeel.lua`:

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

Then reload and verify Hyprland:

```bash
hyprctl reload && hyprctl configerrors
```

### 4. Optional Fastfetch Configuration (`0xWulf` Teal Branding)

A custom `kiri-kage` / `0xWulf` Fastfetch layout and ASCII sentinel emblem are shipped under [`extras/fastfetch/`](extras/fastfetch/) so they never interfere with `omarchy theme install`. To install them locally (backing up any existing user config first):

```bash
mkdir -p ~/.config/fastfetch
[ -f ~/.config/fastfetch/config.jsonc ] && cp ~/.config/fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc.bak
cp ~/.config/omarchy/themes/kiri-kage/extras/fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc
cp ~/.config/omarchy/themes/kiri-kage/extras/fastfetch/logo.txt ~/.config/fastfetch/logo.txt
fastfetch
```

---

## Canonical `0xWulf` Teal Palette Reference

Every surface, border, accent, and text token is anchored strictly on the canonical **0xWulf** teal hex palette. OKLCH coordinates are provided for perceptual reference only; canonical hex values are unaltered. Primary text (`#E2F2F0`) achieves **16.29:1** WCAG contrast on `#0B1313`, muted teal text (`#99F6E4`) achieves **14.92:1**, and primary accent (`#14B8A6`) achieves **7.55:1**.

### Canonical Core Tokens

| Role | Token(s) | Canonical Hex | OKLCH (Reference) | Contrast on `#0B1313` |
|---|---|---|---|---|
| **Primary Accent (Teal 500)** | `accent`, `cyan`, `icon_mark` | `#14B8A6` | `oklch(0.704 0.1230 182.5)` | 7.55:1 |
| **Active Accent / Light Border (Teal 600)** | `hyprland_active_border` end, shell borders | `#0D9488` | `oklch(0.600 0.1038 184.7)` | 5.02:1 |
| **Glow / Highlight / Hover (Teal 300)** | `bright_cyan`, bar active, hover & selected text | `#5EEAD4` | `oklch(0.855 0.1251 181.1)` | 12.71:1 |
| **Dark Highlight / Link (Teal 400)** | `splash_accent`, selected control, countdown | `#2DD4BF` | `oklch(0.785 0.1325 181.9)` | 10.10:1 |
| **Deep Teal Shadow (Teal 900)** | `selection`, `hyprland_inactive_border`, shadow tint | `#134E4A` | `oklch(0.386 0.0590 188.4)` | 1.98:1 |
| **Deep Teal Base (Teal 700)** | idle control borders, graph lows | `#0F766E` | `oklch(0.511 0.0861 186.4)` | 3.44:1 |
| **Base Dark Background** | `background`, bar (`0.80` alpha), terminal bg | `#0B1313` | `oklch(0.179 0.0121 196.1)` | 1.00:1 |
| **Foreground / Primary Text** | `foreground`, `selection_foreground` | `#E2F2F0` | `oklch(0.949 0.0171 187.9)` | 16.29:1 |
| **Muted Teal Text** | `light_foreground`, lock placeholder, menu focus | `#99F6E4` | `oklch(0.910 0.0927 180.4)` | 14.92:1 |

### Supporting Dark Surfaces & Terminal ANSI 16-Color Scheme

| Slot / Token | Name | Hex | OKLCH (Reference) | Contrast on `#0B1313` |
|---|---|---|---|---|
| `dark_background` | Recessed shadow | `#070D0D` | `oklch(0.152 0.0100 196.2)` | 1.04:1 |
| `darker_background` | Deep scrim | `#040808` | `oklch(0.128 0.0090 196.1)` | 1.07:1 |
| `lighter_background` | Elevated mist panel | `#102120` | `oklch(0.232 0.0229 190.9)` | 1.13:1 |
| Black (`0`) | Base dark teal-black | `#0B1313` | `oklch(0.179 0.0121 196.1)` | 1.00:1 |
| Bright Black (`8`) / `muted` | Fog slate | `#5F8F8B` | `oklch(0.615 0.0523 189.3)` | 5.18:1 |
| Red (`1`) | Rust crimson | `#E06C75` | `oklch(0.671 0.1448 17.0)` | 5.88:1 |
| Bright Red (`9`) | Bright rust rose | `#F48790` | `oklch(0.744 0.1329 15.6)` | 7.80:1 |
| Green (`2`) | Wet moorland jade | `#34D399` | `oklch(0.773 0.1535 163.2)` | 9.78:1 |
| Bright Green (`10`) | Luminous jade | `#6EE7B7` | `oklch(0.845 0.1299 165.0)` | 12.34:1 |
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

## What This Theme Ships

Structured cleanly for **Omarchy 4.x**'s template engine (strictly dark mode—no `light.mode` file, and zero code-executing files at repository root so `omarchy theme install` succeeds without warnings):

- `colors.toml` — Complete semantic dark palette (`mode = "dark"`), automatically generating themed configs for **Hyprland** (`#14B8A6` → `#0D9488` active gradient, `#134E4A` inactive border), **foot**, **Ghostty**, **Alacritty**, **Kitty**, **Neovim**, **Helix**, **VS Code**, **Obsidian**, **Qt**, **GTK**, **Chromium**, **Claude**, **Pi**, boot splash, and login screen.
- `shell.toml` — Bespoke Omarchy Shell (Quickshell) surface overrides: murky translucent top bar (`#0B1313` @ `0.80` alpha), glowing `#14B8A6` / `#5EEAD4` launcher and menu highlights, deep `#134E4A` selected surfaces, `#2DD4BF` notification countdowns, and frosted teal lock-screen input rings.
- `btop.theme` — Custom dark teal-mist system monitor theme across CPU, memory, network, temperature, and process graphs.
- `backgrounds/1-kirikage.jpg` — Bundled 2720×1530 *Kirikage no Banpei* sentinel wallpaper.
- `extras/fastfetch/` — Optional `kiri-kage` / `0xWulf` truecolor Fastfetch config and ASCII sentinel emblem.
- `extras/hypr/looknfeel.lua` — Optional Hyprland window geometry (`10px` rounding, balanced gaps, subtle blur, deep `#134E4A` shadows).
- `preview.png` & `previews/palette.png` — Rendered Omarchy theme preview.

---

## Author & License

Created by **Erling Wulf Weinreich (0xWulf)** · `dev@0xwulf.dev`  
Licensed under the [MIT License](LICENSE).
