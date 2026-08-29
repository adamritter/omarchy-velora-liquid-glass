#!/bin/bash

set -euo pipefail

ROOT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
CONFIG_HOME=${XDG_CONFIG_HOME:-"$HOME/.config"}
HYPR_DIR="$CONFIG_HOME/hypr"
HYPR_CONFIG="$HYPR_DIR/hyprland.lua"
MODULE_SOURCE="$ROOT_DIR/extras/velora-liquid-glass.lua"
MODULE_TARGET="$HYPR_DIR/velora-liquid-glass.lua"
BEGIN_MARKER="-- BEGIN Omarchy Velora (managed by setup.sh)"
END_MARKER="-- END Omarchy Velora"
ANCHOR='require("default.hypr.omarchy")'
LOADER='dofile((os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/hypr/velora-liquid-glass.lua")'

backup_file() {
  local file=$1
  local backup

  backup="$file.velora-backup.$(date +%Y%m%d%H%M%S).$$"
  cp -p -- "$file" "$backup"
  printf 'Backed up %s to %s\n' "$file" "$backup"
}

strip_loader() {
  local source=$1
  local destination=$2

  awk -v begin="$BEGIN_MARKER" -v end="$END_MARKER" '
    $0 == begin { skipping = 1; next }
    $0 == end { skipping = 0; next }
    !skipping { print }
  ' "$source" >"$destination"
}

validate_inputs() {
  if [[ ! -f $MODULE_SOURCE ]]; then
    printf 'Missing Velora module: %s\n' "$MODULE_SOURCE" >&2
    exit 1
  fi
  if [[ ! -f $HYPR_CONFIG || -L $HYPR_CONFIG ]]; then
    printf 'Expected a regular Omarchy Hyprland config at %s\n' "$HYPR_CONFIG" >&2
    exit 1
  fi

  if ! grep -Fqx -- "$ANCHOR" "$HYPR_CONFIG"; then
    printf 'Could not find %s in %s; no files were changed.\n' "$ANCHOR" "$HYPR_CONFIG" >&2
    exit 1
  fi
  if [[ -e $MODULE_TARGET && ! -f $MODULE_TARGET ]] || [[ -L $MODULE_TARGET ]]; then
    printf 'Refusing to replace non-regular path: %s\n' "$MODULE_TARGET" >&2
    exit 1
  fi
}

install_loader() {
  local stripped
  local updated

  stripped=$(mktemp)
  updated=$(mktemp)
  trap 'rm -f -- "$stripped" "$updated"' RETURN

  strip_loader "$HYPR_CONFIG" "$stripped"
  awk \
    -v anchor="$ANCHOR" \
    -v begin="$BEGIN_MARKER" \
    -v loader="$LOADER" \
    -v end="$END_MARKER" '
      { print }
      $0 == anchor {
        print begin
        print loader
        print end
      }
    ' "$stripped" >"$updated"

  if ! cmp -s -- "$updated" "$HYPR_CONFIG"; then
    backup_file "$HYPR_CONFIG"
    install -m 0644 -- "$updated" "$HYPR_CONFIG"
  fi

  trap - RETURN
  rm -f -- "$stripped" "$updated"
}

install_module() {
  mkdir -p -- "$HYPR_DIR"
  if [[ -f $MODULE_TARGET ]] && ! cmp -s -- "$MODULE_SOURCE" "$MODULE_TARGET"; then
    backup_file "$MODULE_TARGET"
  fi

  install -m 0644 -- "$MODULE_SOURCE" "$MODULE_TARGET"
}

install_hyprglass() {
  local plugins
  local plain_plugins

  if ! command -v hyprpm >/dev/null 2>&1; then
    printf 'hyprpm is required to install HyprGlass.\n' >&2
    exit 1
  fi

  plugins=$(hyprpm list 2>/dev/null || true)
  plain_plugins=$(sed $'s/\033\\[[0-9;]*m//g' <<<"$plugins")
  if ! grep -qiE 'Plugin[[:space:]]+hyprglass' <<<"$plain_plugins"; then
    hyprpm add https://github.com/hyprnux/hyprglass
    hyprpm enable hyprglass
  elif ! grep -iA1 -E 'Plugin[[:space:]]+hyprglass' <<<"$plain_plugins" | grep -qE 'enabled:[[:space:]]+true'; then
    hyprpm enable hyprglass
  fi
}

reload_hyprland() {
  if command -v hyprctl >/dev/null 2>&1 && [[ -n ${HYPRLAND_INSTANCE_SIGNATURE:-} ]]; then
    if ! hyprctl reload; then
      printf 'Velora is installed, but Hyprland could not reload. Log out and back in once.\n' >&2
    fi
  else
    printf 'Velora is installed. Start or restart Hyprland to load it.\n'
  fi
}

validate_inputs
install_module
install_loader
install_hyprglass
reload_hyprland

printf 'Velora Liquid Glass integration installed.\n'
printf 'It activates automatically when the velora-liquid-glass theme is selected.\n'
