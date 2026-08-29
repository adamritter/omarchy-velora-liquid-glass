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
   The optional setup script wires up windows, the bar, the menu popup and the
   keyboard panel (network/bluetooth/power dropdowns), since layer-shell
   surfaces don't get it by default. Without the optional setup, Velora still
   works as a palette and shell theme, but Omarchy does not execute its
   compositor configuration.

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

Omarchy intentionally does not execute Lua files from Git-installed themes.
This protects theme installation from running arbitrary compositor code, but
it also means installing HyprGlass alone is not enough to apply Velora's
window, blur and layer-surface rules.

Run Velora's setup script once after reviewing it:

```bash
~/.config/omarchy/themes/velora-liquid-glass/setup.sh
```

The script:

- installs and enables
  [hyprglass](https://github.com/hyprnux/hyprglass) through `hyprpm` if needed;
- copies Velora's reviewed Lua module to
  `~/.config/hypr/velora-liquid-glass.lua`;
- adds one clearly marked loader block immediately after Omarchy's theme layer
  in `~/.config/hypr/hyprland.lua`;
- backs up an existing file before changing it;
- reloads Hyprland.

The module reads Omarchy's current theme name on every Hyprland reload. It
enables the complete Velora configuration only for `velora-liquid-glass` and
turns HyprGlass off when another theme is selected. Omarchy reloads Hyprland
during theme changes, so no command needs to be run for later theme switches.

`hyprpm` compiles the plugin against the installed Hyprland version, so the
first setup can take a few minutes. If the effect does not appear immediately,
log out and back in once; compositor plugins occasionally need a fresh session
after their first build.

Confirm that HyprGlass is enabled with:

```bash
hyprpm list
```

### Updating the integration

Theme updates may include changes to the opt-in Lua module. Run `setup.sh`
again to review and install the updated copy. The script is idempotent and does
not duplicate its loader block.

### Uninstalling the integration

Remove Velora's loader and module while leaving the shared HyprGlass plugin
available for other themes:

```bash
~/.config/omarchy/themes/velora-liquid-glass/uninstall.sh
```

To disable HyprGlass as well:

```bash
~/.config/omarchy/themes/velora-liquid-glass/uninstall.sh --disable-hyprglass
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
