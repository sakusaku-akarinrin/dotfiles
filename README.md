# ✉️ Akane Sakurai · Dotfiles

Gentle. Professional. Organized.

Three themes for one ecosystem — Niri (sakura-season, violet-evergarden) and Hyprland (hyprviolet) — sharing ashell, BetterDiscord, Fuzzel, Alacritty and Starship. Switch with a single cp command.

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
├── violet-evergarden/      ✉️ Violet iris blue — quiet & dignified
│   ├── niri/config.kdl
│   ├── BetterDiscord/themes/violet-evergarden.theme.css
│   ├── waybar/config, style.css, lang.sh
│   ├── fuzzel/fuzzel.ini
│   ├── alacritty/
│   │   ├── alacritty.toml
│   │   └── themes/violet-evergarden.toml
│   ├── ashell/config.toml
│   ├── starship/starship.toml
│   ├── wlogout/layout, style.css
│   ├── gtklock/config.ini, style.css
│   ├── swaylock/config
│   ├── mako/config
│   ├── fastfetch/config.jsonc
│   ├── nvim/init.lua
│   └── scripts/fuzzel-emoji
│
└── hyprviolet/            ✉️ Violet Evergarden on Hyprland (Fedora 44)
    ├── hypr/hyprland.lua  (Hyprland 0.57.x Lua config, same palette)
    ├── hyprshell/config.ron, styles.css  (Alt+Tab window switcher)
    ├── BetterDiscord/themes/violet-evergarden.theme.css
    ├── waybar/config, style.css (Hyprland modules)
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
    ├── gtk-3.0/settings.ini, gtk-4.0/settings.ini
    └── scripts/fuzzel-emoji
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

## HyprViolet — Hyprland on Fedora 44

`hyprviolet/` is the Violet Evergarden theme with the compositor swapped from Niri to Hyprland. The bar, launcher, terminal, lock screen and BetterDiscord theme carry over; Waybar uses Hyprland's own modules, the fonts match the README's install step, and `hypr/hyprland.lua` replaces `niri/config.kdl`. Deploy with the same copy pattern:

```bash
cp -r hyprviolet/* ~/.config/
```

Hyprland 0.55 and newer configures itself through Lua (`~/.config/hypr/hyprland.lua`); the legacy hyprlang `.conf` loader is gone by 0.57, so this theme ships `hypr/hyprland.lua` instead of a `niri/config.kdl`. The file follows the official `example/hyprland.lua` from the v0.57.2 release.

### Packages (Fedora 44)

```bash
# Compositor — maintained COPR, verified building 0.57.2 for F42–F45 (x86_64 + aarch64)
sudo dnf copr enable sdegler/hyprland
sudo dnf install hyprland xdg-desktop-portal-hyprland xdg-desktop-portal-gtk adw-gtk3-theme

# Polkit agent (same COPR)
sudo dnf install hyprpolkitagent

# Overview plugin (replaces Niri's built-in overview)
#   hyprexpo was REMOVED from hyprland-plugins upstream (May 2026, unmaintained);
#   Hyprspace is the maintained replacement and builds with hyprpm:
sudo dnf install gcc gcc-c++ make cmake git
hyprpm add https://github.com/KZDKM/Hyprspace
hyprpm enable Hyprspace

# Screenshots — hyprshot is a shell script, not packaged for Fedora
sudo dnf install grim slurp jq libnotify wl-clipboard
git clone https://github.com/Gustash/hyprshot.git ~/Hyprshot
mkdir -p ~/.local/bin
ln -s ~/Hyprshot/hyprshot ~/.local/bin/hyprshot
chmod +x ~/Hyprshot/hyprshot
```

### Alt+Tab switcher — hyprshell

hyprshell draws the Alt+Tab switcher as a row of window cards. It is a GitHub release binary, not a Fedora package, and needs GTK4's layer-shell library at runtime:

```bash
sudo dnf install gtk4 libadwaita gtk4-layer-shell

cd /tmp
curl -LO https://github.com/H3rmt/hyprshell/releases/download/v4.10.10/hyprshell-4.10.10-x86_64.tar.zst
tar --zstd -xf hyprshell-4.10.10-x86_64.tar.zst
install -Dm755 hyprshell ~/.local/bin/hyprshell
# Built-in themes and GUI editor previews (optional — this repo ships its own styles.css)
sudo mkdir -p /usr/share/hyprshell
sudo tar --no-same-owner -xf usr-share.tar -C /usr/share/hyprshell
```

`hyprshell/config.ron` enables only the Switch mode: `alt` + `Tab`, four cards per row, no window filter so every window stays reachable as it was with the `cycle_next` binds. `hyprshell/styles.css` paints it in the Violet palette (midnight-ink plate, navy border, iris highlight on the selected card). The autostart block in `hyprland.lua` runs `hyprshell run`, so it starts with the session, and hyprshell replaces the plain `ALT + TAB` binds while it runs.

After editing the config:

```bash
hyprshell config check     # validates ~/.config/hyprshell/config.ron
```

The Launcher and Overview modes are deliberately left off — fuzzel (`SUPER+D`) and Hyprspace (`SUPER+O`) already fill those roles.

Before first boot:

- **Wallpaper** — the theme does not ship one. Put an image at `~/.config/wallpaper/wallpaper.jpg`; the autostart skips the swww call if it is missing.
- **hyprshell** — optional. Without the binary, Alt+Tab falls back to the plain `cycle_next` binds that stay in `hyprland.lua`; with it, hyprshell takes over the same shortcut.
- **Screenshots** — `~/.local/bin` is added to `PATH` by `hyprland.lua`, and the pictures folder is created at startup, so the binds work without further setup.
- **Monitors** — `hyprland.lua` hardcodes `HDMI-A-1` (top) and `eDP-1` (bottom) in the two `hl.monitor` calls *and* in twelve monitor focus/move binds. If `hyprctl monitors` shows different connectors, update both places.
- **gtklock modules** — `gtklock/config.ini` loads `userinfo-module.so` and `powerbar-module.so`. On Fedora 44, build v4-compatible modules and install them where gtklock looks, or comment out the `modules=` line until you do.
- **Dark apps** — the theme ships `gtk-3.0/settings.ini` and `gtk-4.0/settings.ini` (`adw-gtk3-dark`, `prefer-dark`), and the autostart sets `org.gnome.desktop.interface color-scheme` to `prefer-dark` for libadwaita programs such as Files. Fedora 44 no longer ships the old `Adwaita-dark` GTK3 theme, so install `adw-gtk3-theme`; that key also needs a session bus, and `xdg-desktop-portal-gtk` must be installed for sandboxed/portal apps to see it. Firefox has its own theme switch (**Settings → Appearance → Firefox theme → Dark**), which overrides GTK and is what actually tints its toolbars; set *Website appearance → Dark* there too if you also want pages dark.

Notes on the choices:

- **sdegler over nett00n**: both COPRs build current 0.57.x for Fedora 44, but `nett00n/hyprland` currently disables its `hyprland-plugins` builds, so use sdegler when plugins are involved. Never enable two Hyprland COPRs at once, and avoid the abandoned `solopasha/hyprland`.
- **ashell**: keep your existing build, or use the COPR (`sudo dnf copr enable killcrb/ashell && sudo dnf install ashell`, builds 0.11.0 for F44/F45). ashell has a native Hyprland backend and auto-detects the compositor; `ashell/config.toml` only changes the font family to match the README.
- **gtklock**: on Fedora 44 it is in the official repos (`sudo dnf install gtklock`, 4.0.0) — the COPR step below is only for older releases.
- **swww** is not in the Fedora repos; keep whatever source/cargo build already runs under Niri.
- **Everything else is unchanged** from the Niri themes and already in the Fedora repos: alacritty, fuzzel, wlogout, cliphist, wl-clipboard, playerctl, brightnessctl, fastfetch, neovim.
- **mako** is shipped as a config but not started: ashell owns `org.freedesktop.Notifications`. Start mako only if you disable ashell's notification daemon.

Behavioral differences to expect:

- Workspace model: Hyprland uses numbered workspaces shared across both monitors, not Niri's per-monitor vertical strips.
- Niri's `prefer-no-csd` has no equivalent, so GTK apps keep their own header bars.
- Screenshot naming/location is handled by hyprshot (`HYPRSHOT_DIR` is set to `~/Pictures/Screenshots` in the config), not a compositor option.
- Niri stays installed and selectable at the login screen, so you can compare sessions.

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
```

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
# swww is not packaged for Fedora — use a COPR or build it from source.
# https://github.com/LGFae/swww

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
# Niri themes: violet-evergarden, sakura-season. For hyprviolet use the HyprViolet section's
# `cp -r hyprviolet/* ~/.config/` instead of this per-file block.

# Niri
cp $THEME/niri/config.kdl ~/.config/niri/config.kdl
# Hyprland themes instead ship the compositor config as $THEME/hypr/hyprland.lua

# Waybar
cp $THEME/waybar/config ~/.config/waybar/config
cp $THEME/waybar/style.css ~/.config/waybar/style.css
# Niri themes also carry the language helper; hyprviolet uses waybar's hyprland/language module
[ -f $THEME/waybar/lang.sh ] && cp $THEME/waybar/lang.sh ~/.config/waybar/lang.sh && chmod +x ~/.config/waybar/lang.sh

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

> Niri themes only: press `Mod+Shift+/` to see the hotkey overlay (disabled at startup). Hyprland has no overlay; `hyprviolet/` drops that bind.

| Key | Action |
|---|---|
| `Mod+Return` | Terminal (Alacritty) |
| `Mod+D` | App Launcher (fuzzel) |
| `Mod+Q` | Close window |
| `Mod+Shift+E` | ⏻ Power Menu (wlogout) |
| `Mod+Shift+.` | 😊 Emoji Picker |
| `Mod+Shift+C` | 📋 Clipboard History |
| `Mod+Shift+Slash` | Hotkey Overlay (Niri only) |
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

Super+Alt+L triggers the locker. The Niri keybinds configure both — swap the comment to switch;
`hyprviolet/` binds gtklock only (the swaylock config is included but unused):

```kdl
// Niri lock screen — pick one:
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
