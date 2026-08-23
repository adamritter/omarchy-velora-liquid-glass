# Omarchy Velora — Liquid Glass

**Velora** is a dark **liquid glass theme for Omarchy 4 / Quattro**, built on
Hyprland's native frosted-glass blur and enhanced using the
[hyprglass](https://github.com/hyprnux/hyprglass) compositor plugin —
optional for the theme itself, but required for the full, true liquid-glass
effect — with edge refraction, chromatic aberration and specular highlights,
not just flat blur.

Velora brings a consistent glass treatment to **Hyprland windows, Quickshell
surfaces, the Omarchy bar, menus, notifications, OSD, launcher, lock screen,
and terminal**.

> Built for Omarchy 4 / Quattro.

---

## Preview

![Omarchy Velora liquid glass theme](preview.png)

---

## Two layers of glass

Velora's visual system has two layers, and only the second one is optional:

1. **Native frosted glass (always on).** Hyprland's own blur — gaussian blur,
   contrast/vibrancy tuning, controlled transparency — applied to every
   window and every Quickshell surface (bar, menu, notifications, OSD,
   lock screen, ...). This is the whole theme if you install nothing extra.
2. **True liquid glass (requires the hyprglass plugin).** A separate
   Hyprland compositor plugin, not bundled with this theme — optional for
   Velora as a whole, but required for this effect — that adds a real
   per-pixel shader: edge lensing, chromatic aberration and specular sheen.
   Windows pick this up automatically once the plugin is enabled; the bar,
   the menu popup and the keyboard panel (network/bluetooth/power dropdowns)
   are explicitly wired up for it in `hyprland.lua` since layer-shell
   surfaces don't get it by default. Without the plugin installed, Velora
   looks and works identically using layer 1 only — no errors, no missing
   config.

---

## Screenshots

### Developer Workspace

![Omarchy Velora developer workspace](screenshots/1.png)

### Liquid Glass UI

![Omarchy Velora liquid glass interface](screenshots/2.png)

### Lock Screen

![Omarchy Velora lock screen](screenshots/3.png)

> **Note:** this design is not part of Velora and isn't produced by anything
> in this repo. Omarchy's stock lock screen is a single fixed layout that
> Velora can only tint via `shell.toml`'s `[lock]` colors (see
> [Requirements](#requirements) below for why blur/liquid-glass can't reach
> it). The screen above comes from a separate, third-party Quickshell
> plugin, **[Lock Screen Explorer](https://github.com/SirJul1337/omarchy-lock-explorer)**
> by SirJul1337, which swaps out Omarchy's stock lock service for a picker
> with multiple layouts (colors and fonts still come from your Omarchy
> theme, so it matches Velora automatically). To get the same result:
>
> ```sh
> # 1. Install and enable the plugin
> omarchy plugin add https://github.com/SirJul1337/omarchy-lock-explorer.git --enable
>
> # 2. Restart the shell so it takes over the `lock` IPC target from the stock service
> omarchy restart shell
>
> # 3. Open the picker (browse designs, Enter to select, Esc to close)
> omarchy-shell lock explore
> ```
>
> See that plugin's own README for the full command list (`setDesign`,
> `previewDesign`, avatar/unlock-animation options, etc.) and its
> troubleshooting section if `lock explore` still answers with the stock
> screen after restarting. To go back to Omarchy's stock lock screen:
> `omarchy plugin remove io.github.sirjul1337.lock-explorer && omarchy restart shell`.

---

## Installation

Install Velora directly with Omarchy:

```bash
omarchy theme install https://github.com/shoxjaxon-atabayev/omarchy-velora-liquid-glass
```

After installation, select **Velora** from the Omarchy theme selector.

This gives you the full theme with native frosted glass (layer 1 above).
For the real liquid-glass shader effect, continue with the next section.

---

## Enabling true Liquid Glass (requires the hyprglass plugin)

Velora's `hyprland.lua` already contains the hyprglass configuration —
it only activates once the plugin itself is installed and loaded. Nothing
in this theme needs to be edited to turn it on.

1. **Add and enable the plugin with `hyprpm`:**

   ```bash
   hyprpm add https://github.com/hyprnux/hyprglass
   hyprpm enable hyprglass
   ```

   `hyprpm` compiles the plugin against your currently installed Hyprland
   version, so it needs a C/C++ toolchain and Hyprland's matching headers
   available — normal requirements for any `hyprpm` plugin, not specific to
   Velora. If `hyprpm enable` reports a different plugin name than
   `hyprglass`, run `hyprpm list` and use the name shown there instead.

2. **Reload Hyprland** so the plugin is picked up cleanly:

   ```bash
   hyprctl reload
   ```

   If the effect doesn't show up, fully restart the Hyprland session
   (log out/in) — plugin binaries sometimes need a fresh compositor start,
   not just a config reload.

3. **Confirm it's loaded:**

   ```bash
   hyprpm list
   ```

   should show `hyprglass` as enabled. Once it is, windows show the liquid
   glass shader immediately; the bar, the menu popup and the keyboard panel
   pick it up too via the layer rules already defined in `hyprland.lua`.

4. **To go back to frosted-only glass**, disable the plugin — Velora needs
   no changes on its side either way:

   ```bash
   hyprpm disable hyprglass
   ```

hyprglass is an independent project, not maintained as part of Velora —
optional for the theme as a whole, but required for the full Liquid Glass
effect described above. See its own repo for troubleshooting
plugin-specific issues.

---

## Features

- Dark liquid-glass aesthetic: native frosted blur everywhere, true
  shader-based refraction/chromatic aberration/specular highlights on
  windows, bar, menu and keyboard panel when hyprglass is enabled
- Strong wallpaper-aware background blur
- Dark translucent window surfaces
- Consistent glass treatment across Omarchy UI
- Hyprland blur and window transparency
- Quickshell / Quattro surfaces
- Glass-style menus, launcher, notifications and OSD
- Dark frosted lock screen
- Alacritty / kitty / Ghostty terminal theming
- Developer-focused dark color palette
- High-contrast typography and subtle accents

---

## Design

Velora is built around a dark liquid-glass visual language.

The theme combines:

- Dark tinted surfaces
- Strong background blur, with per-pixel shader refraction on top (requires
  the hyprglass plugin)
- Controlled transparency
- Subtle borders
- Muted blue and red accents
- Consistent contrast across desktop surfaces

The goal is to make wallpaper and background content remain visible
through the glass while keeping applications and UI elements readable.

---

## Components

Velora currently provides styling for:

- Hyprland (windows, borders, animations)
- Quickshell / Omarchy 4
- Omarchy Bar
- Launcher / Menu
- Clipboard and emoji pickers
- Notifications
- OSD
- Polkit
- Lock Screen
- Alacritty / kitty / Ghostty

Of these, the **bar, the menu popup and the keyboard panel** additionally
get the true hyprglass shader effect when the plugin is installed; every
other surface (clipboard, emoji picker, notifications, OSD, polkit, lock
screen) uses Hyprland's native frosted blur only.

---

## Requirements

- Omarchy 4 / Quattro
- Hyprland
- Quickshell
- Required for the full Liquid Glass effect (optional otherwise):
  [hyprglass](https://github.com/hyprnux/hyprglass) (via `hyprpm`) — see
  [Enabling true Liquid Glass](#enabling-true-liquid-glass-requires-the-hyprglass-plugin)
  above. The theme works fully without it, using native frosted glass only.

---

## Repository

**Velora — Liquid Glass Theme for Omarchy**

If you like the theme, consider giving the repository a ⭐ on GitHub.
