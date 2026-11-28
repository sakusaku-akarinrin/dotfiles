-- ╭──────────────────────────────────────────────────────────╮
-- │   ✉️  HyprViolet · Hyprland Config  ✉️                    │
-- │   Violet Evergarden theme — ported from niri/config.kdl │
-- ╰──────────────────────────────────────────────────────────╯
--
-- Palette — "Violet Evergarden" (ヴァイオレット・エヴァーガーデン)
--   Violet iris ...... #8888cc   active accent (her eyes)
--   Golden letter .... #d4b06a   brass typewriter
--   Navy uniform ..... #5a6088   inactive
--   Crimson seal ..... #c04858   urgent (wax seal red)
--   Emerald brooch ... #5a9e7a   positive / success
--   Midnight ink ..... #1a1830   bar background
--
-- Written for Hyprland 0.57.x, which configures itself through Lua
-- (~/.config/hypr/hyprland.lua). Syntax follows the official
-- example/hyprland.lua from the v0.57.2 release.
--
-- Keybinds mirror violet-evergarden/niri/config.kdl one-to-one wherever
-- dwindle has an equivalent. Deliberately dropped (agreed with P'Sun):
--   scrolling columns + consume/expel  (Mod+Bracket / Comma / Period)
--   tabbed columns                      (Mod+W, hy3 plugin if ever needed)
--   preset column widths               (Mod+R, mouse resize instead)
--   hotkey overlay                      (Mod+Shift+Slash)
--   shortcuts-inhibit toggle            (Mod+Escape)

local mainMod = "SUPER"

-- ─── Monitors ────────────────────────────────────────────────────
-- Carried over from the Niri theme: external monitor above the laptop panel.
-- Connector names can differ from Niri — check `hyprctl monitors`
-- and rename the outputs if these two do not match.

hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1920x1080@60",
    position = "0x0",
    scale    = 1,
})

hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@60",
    position = "0x1080",
    scale    = 1,
})

-- ─── Environment ─────────────────────────────────────────────────

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Keep screenshots in the same folder Niri used (hyprshot reads HYPRSHOT_DIR).
local ok, home = pcall(function() return os.getenv("HOME") end)
if ok and home then
    hl.env("HYPRSHOT_DIR", home .. "/Pictures/Screenshots")
    -- README installs hyprshot's symlink into ~/.local/bin, which a display
    -- manager session does not always inherit in PATH.
    local okPath, path = pcall(function() return os.getenv("PATH") end)
    if okPath and path and not (":" .. path .. ":"):find(":" .. home .. "/.local/bin:", 1, true) then
        hl.env("PATH", home .. "/.local/bin:" .. path)
    end
end

-- ─── Look and feel ───────────────────────────────────────────────

hl.config({
    general = {
        -- Niri ships `gaps 12`; narrowed here on request (4 leaves a tight
        -- gutter while keeping the 2 px border readable).
        gaps_in  = 4,
        gaps_out = 4,

        border_size = 2, -- Niri: border { width 2 }

        col = {
            -- Active gradient: violet iris into golden brass, 135 degrees.
            active_border   = { colors = { "rgba(8888ccee)", "rgba(d4b06aee)" }, angle = 135 },
            inactive_border = "rgba(5a6088ee)", -- navy uniform
        },

        -- Resize tiled windows by dragging borders and gaps
        -- (plus SUPER + RMB further down).
        resize_on_border = true,

        layout = "dwindle",
    },

    decoration = {
        rounding = 10, -- Niri: geometry-corner-radius 10

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        -- Niri: shadow { softness 24, offset y=4, color #00000032 }
        shadow = {
            enabled      = true,
            range        = 24,
            render_power = 4,
            color        = "rgba(00000032)",
        },

        -- Niri: blur { passes 3, offset 3.0, noise 0.02, saturation 1.5 }
        blur = {
            enabled  = true,
            size     = 6,
            passes   = 3,
            noise    = 0.02,
            vibrancy = 0.5,
        },
    },

    animations = { enabled = true },

    dwindle = {
        preserve_split = true, -- remember manual splits across focus moves
    },

    input = {
        kb_layout = "us,th",       -- Niri: xkb layout "us,th"
        numlock_by_default = true, -- Niri: numlock
        follow_mouse = 1,          -- Niri: focus-follows-mouse
        touchpad = {
            natural_scroll = true, -- Niri: natural-scroll
            -- tap-to-click is already on by default in Hyprland (Niri: tap)
        },
    },

    misc = {
        force_default_wallpaper = 0,  -- no mascot wallpapers; swww owns the wallpaper
        disable_hyprland_logo   = true,
        -- Both default to false, so `hl.dsp.dpms({ action = "off" })`
        -- (SUPER+SHIFT+P) would leave the screens black with no way back.
        mouse_move_enables_dpms = true,
        key_press_enables_dpms  = true,
    },
})

-- ─── Animations ──────────────────────────────────────────────────
-- `speed` is a duration in deciseconds (1 ds = 100 ms), so lower is faster.
-- Hyprland 0.57 compiles the animation tree with a global default of 8
-- (800 ms), and the animated nodes inherit it, which reads as sluggish; this
-- set lands at 200-300 ms. Anything not named here inherits `global`.
-- Raise the numbers if it ever feels too abrupt.

hl.animation({ leaf = "global",     enabled = true, speed = 3,   bezier = "default" })
hl.animation({ leaf = "windows",    enabled = true, speed = 3,   bezier = "default" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2,   bezier = "default" })
hl.animation({ leaf = "layers",     enabled = true, speed = 2,   bezier = "default" })
hl.animation({ leaf = "fade",       enabled = true, speed = 2.5, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3,   bezier = "default" })

-- ─── Trackpad gestures ───────────────────────────────────────────
-- Gestures are opt-in in 0.57: nothing is registered on a fresh config, so a
-- three-finger swipe does nothing until it is declared here. `action =
-- "workspace"` is Hyprland's workspace swipe; it honours the
-- gestures:workspace_swipe_* options (distance, invert, create_new, ...) and
-- leaves vertical swipes free for Hyprspace's swipe-to-open.

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- ─── Autostart ───────────────────────────────────────────────────

hl.on("hyprland.start", function()
    hl.exec_cmd("ashell")                     -- bar + notification daemon (mako is not started)
    -- Alt+Tab switcher; registers its own bind from ~/.config/hyprshell/config.ron.
    hl.exec_cmd("hyprshell run")
    hl.exec_cmd("swww-daemon")
    -- swww needs a moment before it accepts an image; skip cleanly if no wallpaper is installed.
    hl.exec_cmd([[sleep 0.5 && { [ -f "$HOME/.config/wallpaper/wallpaper.jpg" ] && swww img "$HOME/.config/wallpaper/wallpaper.jpg"; } || true]])
    hl.exec_cmd("mkdir -p ~/Pictures/Screenshots")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    -- hyprpm-managed plugins (Hyprspace) are not loaded until hyprpm loads them.
    hl.exec_cmd("hyprpm reload -n")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    -- Dark apps. GTK3 programs read ~/.config/gtk-3.0/settings.ini; libadwaita
    -- ones (Files, the Settings panels, ...) read this dconf key, so it needs a
    -- session bus. Both commands are no-ops if gsettings is unavailable.
    hl.exec_cmd([[command -v gsettings >/dev/null 2>&1 && { gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'; gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'; } || true]])
end)

-- ─── Window rules ────────────────────────────────────────────────

-- Firefox Picture-in-Picture: float instead of taking a whole tile.
hl.window_rule({
    name  = "firefox-pip-float",
    -- Hyprland matches window-rule regexes against the whole string (RE2 full
    -- match), so cover the RPM and Flatpak app ids explicitly.
    match = { class = "^(firefox|org\\.mozilla\\.firefox)$", title = "^Picture-in-Picture$" },
    float = true,
})

-- Alacritty needs no rule here: it sets its own opacity (0.85) and Hyprland
-- blurs behind transparent windows automatically when decoration.blur is on.
-- The Niri-specific draw-border-with-background / background-effect rules
-- do not exist in Hyprland and are simply not needed.

-- ─── Launchers ───────────────────────────────────────────────────

hl.bind(mainMod .. " + RETURN",        hl.dsp.exec_cmd("alacritty"))
hl.bind(mainMod .. " + D",             hl.dsp.exec_cmd("fuzzel"))
hl.bind(mainMod .. " + SHIFT + PERIOD", hl.dsp.exec_cmd("~/.config/scripts/fuzzel-emoji"))
hl.bind(mainMod .. " + SHIFT + C",     hl.dsp.exec_cmd("cliphist list | fuzzel -d | cliphist decode | wl-copy"))

-- ─── Lock and session ────────────────────────────────────────────

hl.bind("SUPER + ALT + L",         hl.dsp.exec_cmd("gtklock"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("wlogout"))     -- power menu
hl.bind("CTRL + ALT + DELETE",     hl.dsp.exit())                  -- Niri: quit
-- Monitors off; any key or mouse movement wakes them (misc.*_enables_dpms).
-- Delayed because key_press_enables_dpms would otherwise re-enable DPMS on the
-- very key event that triggered this bind.
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("sleep 1 && hyprctl dispatch dpms off"))

-- Screen reader toggle (Niri: allow-when-locked)
hl.bind("SUPER + ALT + S", hl.dsp.exec_cmd("pkill orca || exec orca"), { locked = true })

-- ─── Audio / media / brightness (ashell OSD) ─────────────────────

hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("ashell msg volume-up"),             { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("ashell msg volume-down"),           { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("ashell msg volume-toggle-mute"),    { locked = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("ashell msg microphone-toggle-mute"), { locked = true })
hl.bind("XF86MonBrightnessUp",    hl.dsp.exec_cmd("ashell msg brightness-up"),         { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",  hl.dsp.exec_cmd("ashell msg brightness-down"),       { locked = true, repeating = true })
hl.bind("XF86AudioPlay",          hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioStop",          hl.dsp.exec_cmd("playerctl stop"),       { locked = true })
hl.bind("XF86AudioPrev",          hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
hl.bind("XF86AudioNext",          hl.dsp.exec_cmd("playerctl next"),       { locked = true })

-- ─── Overview (Hyprspace plugin) ─────────────────────────────────
-- Niri's built-in overview (Mod+O) has no core equivalent in Hyprland.
-- hyprexpo was removed from hyprland-plugins upstream (May 2026, unmaintained);
-- Hyprspace is the maintained replacement:
--   hyprpm add https://github.com/KZDKM/Hyprspace
--   hyprpm enable Hyprspace
hl.bind(mainMod .. " + O", function()
    -- Hyprspace registers hl.plugin.overview only after hyprpm loads it.
    if hl.plugin and hl.plugin.overview then
        hl.plugin.overview.toggle()
    end
end)

-- Uncomment after enabling Hyprspace to tint the overview panel violet:
-- hl.config({
--     plugin = {
--         overview = {
--             panelColor                = "#1a1830",          -- midnight ink
--             panelBorderColor          = "#8888cc",          -- violet iris
--             workspaceActiveBackground = "rgba(90, 96, 136, 0.8)", -- navy uniform
--             workspaceActiveBorder     = "rgb(136, 136, 204)",
--             onBottom                  = false,
--             autoDrag                  = true,
--         },
--     },
-- })

-- ─── Alt+Tab window cycling ──────────────────────────────────────
-- Niri's recent-windows switcher has no direct Hyprland equivalent; these are
-- plain cycles kept as the fallback. hyprshell (started in the autostart
-- block) unbinds and replaces both binds with its card switcher at runtime,
-- and leaves them in place when the binary is not installed.

hl.bind("ALT + TAB",         hl.dsp.window.cycle_next({ next = true }))
hl.bind("ALT + SHIFT + TAB", hl.dsp.window.cycle_next({ next = false }))

-- ─── Close ───────────────────────────────────────────────────────

hl.bind(mainMod .. " + Q", hl.dsp.window.close())

-- ─── Focus (Niri: focus-column/window) ───────────────────────────

hl.bind(mainMod .. " + H",      hl.dsp.focus({ direction = "left"  }))
hl.bind(mainMod .. " + J",      hl.dsp.focus({ direction = "down"  }))
hl.bind(mainMod .. " + K",      hl.dsp.focus({ direction = "up"    }))
hl.bind(mainMod .. " + L",      hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + LEFT",   hl.dsp.focus({ direction = "left"  }))
hl.bind(mainMod .. " + DOWN",   hl.dsp.focus({ direction = "down"  }))
hl.bind(mainMod .. " + UP",     hl.dsp.focus({ direction = "up"    }))
hl.bind(mainMod .. " + RIGHT",  hl.dsp.focus({ direction = "right" }))

-- ─── Move windows (Niri: move-column/window) ──────────────────────

hl.bind(mainMod .. " + CTRL + H",     hl.dsp.window.move({ direction = "left"  }))
hl.bind(mainMod .. " + CTRL + J",     hl.dsp.window.move({ direction = "down"  }))
hl.bind(mainMod .. " + CTRL + K",     hl.dsp.window.move({ direction = "up"    }))
hl.bind(mainMod .. " + CTRL + L",     hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + LEFT",  hl.dsp.window.move({ direction = "left"  }))
hl.bind(mainMod .. " + CTRL + DOWN",  hl.dsp.window.move({ direction = "down"  }))
hl.bind(mainMod .. " + CTRL + UP",    hl.dsp.window.move({ direction = "up"    }))
hl.bind(mainMod .. " + CTRL + RIGHT", hl.dsp.window.move({ direction = "right" }))

-- ─── Monitors ────────────────────────────────────────────────────
-- Niri's directional monitor binds map to the two physical outputs,
-- since HDMI-A-1 sits directly above eDP-1 (see hl.monitor above).

hl.bind(mainMod .. " + SHIFT + UP",   hl.dsp.focus({ monitor = "HDMI-A-1" }))
hl.bind(mainMod .. " + SHIFT + DOWN", hl.dsp.focus({ monitor = "eDP-1" }))
hl.bind(mainMod .. " + SHIFT + H",    hl.dsp.focus({ monitor = "HDMI-A-1" }))
hl.bind(mainMod .. " + SHIFT + K",    hl.dsp.focus({ monitor = "HDMI-A-1" }))
hl.bind(mainMod .. " + SHIFT + J",    hl.dsp.focus({ monitor = "eDP-1" }))
hl.bind(mainMod .. " + SHIFT + L",    hl.dsp.focus({ monitor = "eDP-1" }))

hl.bind(mainMod .. " + CTRL + SHIFT + UP",   hl.dsp.window.move({ monitor = "HDMI-A-1" }))
hl.bind(mainMod .. " + CTRL + SHIFT + DOWN", hl.dsp.window.move({ monitor = "eDP-1" }))
hl.bind(mainMod .. " + CTRL + SHIFT + H",    hl.dsp.window.move({ monitor = "HDMI-A-1" }))
hl.bind(mainMod .. " + CTRL + SHIFT + K",    hl.dsp.window.move({ monitor = "HDMI-A-1" }))
hl.bind(mainMod .. " + CTRL + SHIFT + J",    hl.dsp.window.move({ monitor = "eDP-1" }))
hl.bind(mainMod .. " + CTRL + SHIFT + L",    hl.dsp.window.move({ monitor = "eDP-1" }))

-- ─── Workspaces ──────────────────────────────────────────────────
-- Numbered, created on demand. Niri's per-monitor workspace strips do not
-- exist here: workspaces are shared across both monitors.

for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i,        hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + CTRL + " .. i, hl.dsp.window.move({ workspace = i, follow = true })) -- move + follow
end

-- Adjacent workspaces (Niri: focus-workspace down/up on U/I, Page_Down/Page_Up)
-- 0.57 selectors: `+N` targets a numbered workspace (creating it on demand),
-- `m+N` walks the workspaces that already exist on this monitor, and `e+N`
-- (the old spelling here) cycles across *all* monitors — not what Niri did.
hl.bind(mainMod .. " + U",         hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + PAGE_DOWN", hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + I",         hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + PAGE_UP",   hl.dsp.focus({ workspace = "m-1" }))

-- Arrow-key workspace walk: SHIFT + Left/Right steps to the previous/next
-- numbered workspace, and adding CTRL takes the focused window along. These
-- use the plain `±1` selector, a true numeric increment: it creates the
-- workspace when it does not exist, does not wrap, and does not skip over
-- empty workspaces. (U/I, Page_Up/Down and the wheel keep the `m±1` cycling
-- behaviour, which walks only the workspaces that already exist here.)
hl.bind(mainMod .. " + SHIFT + LEFT",  hl.dsp.focus({ workspace = "-1" }))
hl.bind(mainMod .. " + SHIFT + RIGHT", hl.dsp.focus({ workspace = "+1" }))
hl.bind(mainMod .. " + CTRL + SHIFT + LEFT",  hl.dsp.window.move({ workspace = "-1", follow = true }))
hl.bind(mainMod .. " + CTRL + SHIFT + RIGHT", hl.dsp.window.move({ workspace = "+1", follow = true }))

-- Move window to adjacent workspace, silently (Niri: Mod+Ctrl+U/I, Page_Down/Page_Up)
-- Moving creates the next workspace, as Niri does when the strip runs out.
hl.bind(mainMod .. " + CTRL + U",          hl.dsp.window.move({ workspace = "+1", follow = false }))
hl.bind(mainMod .. " + CTRL + PAGE_DOWN",  hl.dsp.window.move({ workspace = "+1", follow = false }))
hl.bind(mainMod .. " + CTRL + I",          hl.dsp.window.move({ workspace = "-1", follow = false }))
hl.bind(mainMod .. " + CTRL + PAGE_UP",    hl.dsp.window.move({ workspace = "-1", follow = false }))

-- Workspace scroll (Niri: Mod + wheel). Horizontal/Shift column scrolls were
-- column-specific and are dropped.
hl.bind(mainMod .. " + mouse_down",        hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + mouse_up",          hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + CTRL + mouse_down", hl.dsp.window.move({ workspace = "+1", follow = false }))
hl.bind(mainMod .. " + CTRL + mouse_up",   hl.dsp.window.move({ workspace = "-1", follow = false }))

-- ─── Sizing ──────────────────────────────────────────────────────
-- Niri used percentage widths (set-column-width ±10%); dwindle resizes in
-- pixels. Mouse resizing: drag borders/gaps, or SUPER + RMB below.

hl.bind(mainMod .. " + MINUS",         hl.dsp.window.resize({ x = -100, y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + EQUAL",         hl.dsp.window.resize({ x = 100,  y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + MINUS", hl.dsp.window.resize({ x = 0,   y = -100, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + EQUAL", hl.dsp.window.resize({ x = 0,   y = 100,  relative = true }), { repeating = true })

-- Mouse: move with SUPER + LMB, resize with SUPER + RMB.
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- ─── Fullscreen family (Niri: maximize-column / fullscreen-window) ─

hl.bind(mainMod .. " + F",        hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
-- Niri's maximize-window-to-edges (Mod+M) collapses to maximize in dwindle:
hl.bind(mainMod .. " + M",        hl.dsp.window.fullscreen({ mode = "maximized" }))
-- Niri's center-column (Mod+C): centers floating windows only in dwindle.
hl.bind(mainMod .. " + C",        hl.dsp.window.center())

-- ─── Floating ────────────────────────────────────────────────────

hl.bind(mainMod .. " + V",        hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.window.cycle_next({ floating = true })) -- Niri: switch focus between floating and tiling

-- ─── Screenshots (hyprshot) ──────────────────────────────────────
-- Niri: Print = region, Ctrl+Print = whole screen, Alt+Print = window.
-- Saves land in HYPRSHOT_DIR (~/Pictures/Screenshots, set above).

hl.bind("PRINT",       hl.dsp.exec_cmd("hyprshot -m region"))
hl.bind("CTRL + PRINT", hl.dsp.exec_cmd("hyprshot -m output"))
hl.bind("ALT + PRINT",  hl.dsp.exec_cmd("hyprshot -m window"))

-- ─── Keyboard layout ─────────────────────────────────────────────
-- Niri needed a niri-msg loop script; hyprctl can address all keyboards
-- at once, so no script is needed.

hl.bind("ALT + SHIFT + 1", hl.dsp.exec_cmd("hyprctl switchxkblayout all 0"))
hl.bind("ALT + SHIFT + 2", hl.dsp.exec_cmd("hyprctl switchxkblayout all 1"))
