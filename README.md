# ✉️ Akane Sakurai · Dotfiles

Gentle. Professional. Organized.

Two themes for Niri + ashell + BetterDiscord + Fuzzel + Alacritty + Starship — switch with a single cp command.

## What's inside

```
dotfiles/
├── sakura-season/          🌸 Cherry blossom pink — soft & warm
│   ├── niri/config.kdl
│   ├── BetterDiscord/themes/sakura-season.theme.css
│   ├── quickshell/blur-backdrop/shell.qml
│   ├── waybar/config, style.css, lang.sh
│   ├── fuzzel/fuzzel.ini
│   ├── alacritty/
│   │   ├── alacritty.toml
│   │   └── themes/sakura-season.toml
│   ├── ashell/config.toml
│   ├── starship/starship.toml
│   ├── wlogout/layout, style.css
│   ├── gtklock/config.ini, style.css
│   ├── swaylock/config
│   ├── mako/config
│   ├── fastfetch/config.jsonc
│   ├── nvim/init.lua
│   └── scripts/fuzzel-emoji, wallpaper-blur.sh
│
└── violet-evergarden/      ✉️ Violet iris blue — quiet & dignified
    ├── niri/config.kdl
    ├── BetterDiscord/themes/violet-evergarden.theme.css
    ├── quickshell/blur-backdrop/shell.qml
    ├── waybar/config, style.css, lang.sh
    ├── fuzzel/fuzzel.ini
    ├── alacritty/
    │   ├── alacritty.toml
    │   └── themes/violet-evergarden.toml
    ├── ashell/config.toml
    ├── starship/starship.toml
    ├── wlogout/layout, style.css
    ├── gtklock/config.ini, style.css
    ├── swaylock/config
    ├── mako/config
    ├── fastfetch/config.jsonc
    ├── nvim/init.lua
    └── scripts/fuzzel-emoji, wallpaper-blur.sh
```

## Themes

### 🌸 Sakura Season (桜の季節)

Soft, warm, and inviting. Cherry blossom pink meets lavender grey.

| Element | Color |
|---|---|
| Accent | `#f0a0b0` (cherry blossom pink) |
| Border | `#d4a8b8` (pale rose) |
| Urgent | `#d44a5a` (madder red — 茜) |
| Inactive | `#7b7b9e` (soft lavender) |

### ✉️ Violet Evergarden (ヴァイオレット・エヴァーガーデン)

Quiet, dignified, and precise. Violet iris meets golden brass.

| Element | Color |
|---|---|
| Accent | `#8888cc` (violet iris — her eyes) |
| Golden | `#d4b06a` (brass typewriter keys) |
| Urgent | `#c04858` (crimson wax seal) |
| Inactive | `#5a6088` (navy uniform blue) |
| Positive | `#5a9e7a` (emerald brooch) |

## Dependencies

### Core (required)

```bash
# Wayland compositor
sudo dnf install niri

# Terminal
sudo dnf install alacritty

# App launcher
sudo dnf install fuzzel

# Status bar — ashell (replaces waybar)
sudo dnf copr enable killcrb/ashell
sudo dnf install ashell

# Shell prompt — Starship
sudo dnf copr enable atim/starship
sudo dnf install starship

# Editor
sudo dnf install neovim

# System fetch — fastfetch (themed, color-coded sections with progress bars)
sudo dnf install fastfetch

# Audio (volume keys, mute, media controls)
sudo dnf install wireplumber playerctl

# Brightness (laptop backlight keys)
sudo dnf install brightnessctl

# Add starship to your shell (~/.bashrc or ~/.zshrc):
# eval "$(starship init bash)"   # bash
# eval "$(starship init zsh)"    # zsh
```

> **Waybar** is still included in the repo as a legacy alternative but no longer active — ashell is the current bar.

### BetterDiscord

Each desktop theme includes a standalone BetterDiscord theme:

- **Sakura Season:** cherry-blossom pink, plum surfaces and lavender links.
- **Violet Evergarden:** iris blue, navy surfaces and restrained brass details.

Both support Discord's Dark, Darker, Midnight and Light appearance classes. The three dark modes intentionally share the desktop palette; Light uses matching light surfaces with darker text and links. Current Visual Refresh semantic colors and older desktop variables are covered.

Themes are local-only vanilla CSS: no remote imports, downloaded fonts, wallpaper requests, plugins or build step. Native layout, fonts, avatars, role colors, presence indicators and critical/danger controls are preserved. Selected channels, mentions, reactions, the composer, menus and code blocks receive small finishing details. Keyboard focus remains visible; reduced motion and native high-contrast/forced-color modes are respected.

BetterDiscord must already be installed in your Discord client. On native Linux, its default theme folder is `~/.config/BetterDiscord/themes/`; use **Settings → BetterDiscord → Themes → Open Themes Folder** to confirm the path for your installation, especially Flatpak or a custom XDG directory.

Copy the selected theme there and enable **only one** of these themes. Disable competing color themes while checking it. Edit the documented `--aii-*` values at the top of the file to customize the palette and composer radius; synchronize the HSL companions if changing the brand colors.

To preview without Discord, open [`tests/betterdiscord/preview.html`](tests/betterdiscord/preview.html). This is an explicitly labeled representative fixture, not a live Discord client. See [`tests/betterdiscord/README.md`](tests/betterdiscord/README.md) for repeatable syntax, deployment and browser checks. Discord can change its selectors and tokens; the fixture does not guarantee every screen in a future client build.

### Screen locker — gtklock (GNOME-style interactive)

```bash
sudo dnf copr enable wef/gtklock
sudo dnf install gtklock
# PAM config may install to /usr/local — copy to where Linux reads it:
sudo cp /usr/local/etc/pam.d/gtklock /etc/pam.d/gtklock
```

Optional modules (user avatar + power buttons):

```bash
# Build dependencies
sudo dnf install meson gcc gtk3-devel accountsservice-devel git

# User info module (avatar + username)
git clone https://github.com/jovanlanik/gtklock-userinfo-module
cd gtklock-userinfo-module
meson setup build
ninja -C build
sudo ninja -C build install
cd ..

# Power bar module (shutdown, reboot, suspend)
git clone https://github.com/jovanlanik/gtklock-powerbar-module
cd gtklock-powerbar-module
meson setup build
ninja -C build
sudo ninja -C build install

### Alternative: swaylock-effects (blur, vignette, clock)

Build from source — the jirutka fork uses `ext-session-lock-v1` (Niri's protocol).

```bash
sudo dnf install meson gcc wayland-devel pam-devel cairo-devel \
  libxkbcommon-devel gdk-pixbuf2-devel scdoc git
git clone https://github.com/jirutka/swaylock-effects
cd swaylock-effects
meson setup build
ninja -C build
sudo ninja -C build install
sudo cp /usr/local/etc/pam.d/swaylock /etc/pam.d/swaylock
```

### Fonts

These dotfiles use **Adwaita Mono Nerd Font** — your familiar Adwaita Mono with full icon glyphs
for Starship, waybar, fuzzel, and everything that needs Nerd Font symbols.

```bash
# 1. Download the Nerd Font patched version
curl -L -o /tmp/AdwaitaMono.tar.xz \
  https://github.com/ryanoasis/nerd-fonts/releases/latest/download/AdwaitaMono.tar.xz

# 2. Install to your local font directory
mkdir -p ~/.local/share/fonts
tar -xf /tmp/AdwaitaMono.tar.xz -C ~/.local/share/fonts/

# 3. Refresh font cache
fc-cache -fv

# 4. Verify it's available
fc-list | grep -i "AdwaitaMono.*Nerd"
# Expected: AdwaitaMono Nerd Font:style=Regular
```

> **Font family name in config:** `"AdwaitaMono Nerd Font"`

### Optional

```bash
# Wallpaper (animated transitions)
sudo dnf install swww

# Session lifecycle (DMS — enables proper login/logout flow)
sudo dnf install dms

# Blurred wallpaper in the Niri Overview backdrop
sudo dnf install quickshell

# Power menu (Mod+Shift+E)
sudo dnf install wlogout

# Notifications (per-theme styled toasts)
sudo dnf install mako

# Clipboard history (Mod+Shift+C)
sudo dnf install cliphist wl-clipboard

# Emoji picker (Mod+Shift+.) — needs curl or wget for first-run download
sudo dnf install curl

# GUI audio mixer (on-click from waybar)
sudo dnf install pavucontrol

# Network editor (on-click from waybar)
sudo dnf install nm-connection-editor

# Icon theme (fuzzel app icons)
sudo dnf install papirus-icon-theme
```

## Installation

```bash
git clone git@github.com:sakusaku-akarinrin/dotfiles.git
cd dotfiles

# Pick your theme (e.g. violet-evergarden)
THEME=violet-evergarden

# Niri
cp $THEME/niri/config.kdl ~/.config/niri/config.kdl

# Waybar
cp $THEME/waybar/config ~/.config/waybar/config
cp $THEME/waybar/style.css ~/.config/waybar/style.css
cp $THEME/waybar/lang.sh ~/.config/waybar/lang.sh
chmod +x ~/.config/waybar/lang.sh

# Fuzzel (app launcher)
cp $THEME/fuzzel/fuzzel.ini ~/.config/fuzzel/fuzzel.ini

# ashell (status bar)
mkdir -p ~/.config/ashell
cp $THEME/ashell/config.toml ~/.config/ashell/config.toml

# BetterDiscord (enable the copied theme in Discord settings)
mkdir -p ~/.config/BetterDiscord/themes
cp "$THEME/BetterDiscord/themes/$THEME.theme.css" ~/.config/BetterDiscord/themes/

# Starship (shell prompt)
mkdir -p ~/.config/starship
cp $THEME/starship/starship.toml ~/.config/starship/starship.toml
# Some distros (Fedora) need the path explicitly set
grep -q 'STARSHIP_CONFIG' ~/.bashrc || echo 'export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"' >> ~/.bashrc

# wlogout (power menu)
mkdir -p ~/.config/wlogout
cp $THEME/wlogout/style.css ~/.config/wlogout/style.css
cp $THEME/wlogout/layout ~/.config/wlogout/layout

# Alacritty (terminal)
cp $THEME/alacritty/alacritty.toml ~/.config/alacritty/alacritty.toml
mkdir -p ~/.config/alacritty/themes
cp $THEME/alacritty/themes/*.toml ~/.config/alacritty/themes/

# gtklock (screen locker)
mkdir -p ~/.config/gtklock
cp $THEME/gtklock/config.ini ~/.config/gtklock/config.ini
cp $THEME/gtklock/style.css ~/.config/gtklock/style.css

# Or swaylock instead:
# cp $THEME/swaylock/config ~/.config/swaylock/config

# Mako (notification daemon)
mkdir -p ~/.config/mako
cp $THEME/mako/config ~/.config/mako/config

# Fastfetch (system info display)
mkdir -p ~/.config/fastfetch
cp $THEME/fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc
# Optional: auto-run on terminal open
# echo 'fastfetch' >> ~/.bashrc

# Neovim (theme-matched editor)
mkdir -p ~/.config/nvim
cp $THEME/nvim/init.lua ~/.config/nvim/init.lua

# Scripts (emoji picker + backdrop blur)
mkdir -p ~/.config/scripts
cp $THEME/scripts/fuzzel-emoji ~/.config/scripts/fuzzel-emoji
chmod +x ~/.config/scripts/fuzzel-emoji
cp $THEME/scripts/wallpaper-blur.sh ~/.config/scripts/wallpaper-blur.sh
chmod +x ~/.config/scripts/wallpaper-blur.sh

# Overview backdrop — blurred wallpaper surface (Quickshell)
mkdir -p ~/.config/quickshell
cp -r $THEME/quickshell/blur-backdrop ~/.config/quickshell/blur-backdrop
~/.config/scripts/wallpaper-blur.sh

# Wallpaper — place your image here:
mkdir -p ~/.config/wallpaper
# cp ~/Pictures/Wallpapers/violet.jpg ~/.config/wallpaper/wallpaper.jpg

# Register DMS session service (for proper session lifecycle)
systemctl --user add-wants niri.service dms

# Reload Niri
niri msg action quit-and-replace
```

## Keybinds

> Press `Mod+Shift+/` to see the hotkey overlay (disabled at startup).

| Key | Action |
|---|---|
| `Mod+Return` | Terminal (Alacritty) |
| `Mod+D` | App Launcher (fuzzel) |
| `Mod+Q` | Close window |
| `Mod+Shift+E` | ⏻ Power Menu (wlogout) |
| `Mod+Shift+.` | 😊 Emoji Picker |
| `Mod+Shift+C` | 📋 Clipboard History |
| `Mod+Shift+Slash` | Hotkey Overlay |
| `Super+Alt+L` | Lock Screen |
| `Print` | Screenshot |
| `Ctrl+Print` | Screenshot (screen) |
| `Alt+Print` | Screenshot (window) |

## Overview backdrop

In the Overview, niri paints one flat colour behind the whole workspace strip
(`overview { backdrop-color }` — its alpha is ignored, so it can't be made see-through).
The wallpaper only exists *inside* each workspace, which is why the empty space
around them looks grey no matter what you set.

The way around it is `place-within-backdrop` (niri 25.05+): a background-layer surface
whose namespace matches a layer-rule is drawn into the backdrop instead of onto a
workspace. Both themes ship that surface — a small Quickshell file — plus a script
that bakes a blurred copy of the wallpaper:

```bash
~/.config/scripts/wallpaper-blur.sh          # after changing the wallpaper
DIM=62 ~/.config/scripts/wallpaper-blur.sh   # darker than the theme default
```

| Theme | Blur brightness | Saturation | Fallback tint |
|---|---|---|---|
| Sakura Season | 88% | 120% | `#8f7973` |
| Violet Evergarden | 78% | 112% | `#816b63` |

The image is written to `~/.cache/niri-blur/wallpaper-blur.jpg`, so the compositor
does no work at runtime — it is just a JPEG on a layer surface, started at login by
`spawn-sh-at-startup "qs …"`. Press `Mod+O` to see it. Changing the wallpaper only
requires re-running the script; it prints the fresh `backdrop-color` for `config.kdl`.

To opt out, comment out the `spawn-sh-at-startup "qs …"` line and the matching
`layer-rule` — the flat `backdrop-color` takes over again.

## Lock screen

Super+Alt+L triggers your chosen locker. Both are configured in the Niri keybinds —
swap the comment to switch:

```kdl
// Lock screen — pick one:
Super+Alt+L { spawn "gtklock"; }
// Super+Alt+L { spawn "swaylock"; }
```

### gtklock (default)

GNOME-style interactive lock screen with full CSS theming.

| Feature | Sakura Season | Violet Evergarden |
|---|---|---|
| Large clock | ✅ (72px, pink glow) | ✅ (72px, violet glow) |
| Date display | ✅ (`%A, %B %d`) | ✅ (`%A, %B %d`) |
| Idle auto-hide | ✅ (5s, clock scales to 96px) | ✅ (5s, clock turns golden) |
| Wrong p/w feedback | ✅ (red flash, clock turns red) | ✅ (crimson flash, clock turns red) |
| Unlock button | ✅ (themed hover) | ✅ (golden hover) |
| User avatar module | ✅ | ✅ |
| Power bar module | ✅ | ✅ |

### swaylock-effects (alternative)

| Effect | Sakura Season | Violet Evergarden |
|---|---|---|
| Screenshot bg | ✅ | ✅ |
| Blur | `7x5` (soft) | `10x5` (deeper) |
| Vignette | `0.4:0.4` | `0.5:0.5` |
| Clock | ✅ | ✅ |
| Fade-in | `0.2s` | `0.3s` |
| Grace | 2s | 2s |
