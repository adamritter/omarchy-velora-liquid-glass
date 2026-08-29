#!/bin/bash

set -euo pipefail

CONFIG_HOME=${XDG_CONFIG_HOME:-"$HOME/.config"}
HYPR_DIR="$CONFIG_HOME/hypr"
HYPR_CONFIG="$HYPR_DIR/hyprland.lua"
MODULE_TARGET="$HYPR_DIR/velora-liquid-glass.lua"
BEGIN_MARKER="-- BEGIN Omarchy Velora (managed by setup.sh)"
END_MARKER="-- END Omarchy Velora"
DISABLE_PLUGIN=false

if [[ ${1:-} == "--disable-hyprglass" ]]; then
  DISABLE_PLUGIN=true
elif (( $# > 0 )); then
  printf 'Usage: %s [--disable-hyprglass]\n' "$0" >&2
  exit 2
fi

backup_file() {
  local file=$1
  local backup

  backup="$file.velora-backup.$(date +%Y%m%d%H%M%S).$$"
  cp -p -- "$file" "$backup"
  printf 'Backed up %s to %s\n' "$file" "$backup"
}

if [[ -f $HYPR_CONFIG && ! -L $HYPR_CONFIG ]] && grep -Fqx -- "$BEGIN_MARKER" "$HYPR_CONFIG"; then
  updated=$(mktemp)
  trap 'rm -f -- "$updated"' EXIT
  awk -v begin="$BEGIN_MARKER" -v end="$END_MARKER" '
    $0 == begin { skipping = 1; next }
    $0 == end { skipping = 0; next }
    !skipping { print }
  ' "$HYPR_CONFIG" >"$updated"
  backup_file "$HYPR_CONFIG"
  install -m 0644 -- "$updated" "$HYPR_CONFIG"
fi

if [[ -f $MODULE_TARGET ]] && grep -Fqx -- '-- Managed by Omarchy Velora setup.sh.' "$MODULE_TARGET"; then
  rm -f -- "$MODULE_TARGET"
fi

if $DISABLE_PLUGIN; then
  if command -v hyprpm >/dev/null 2>&1; then
    hyprpm disable hyprglass
  else
    printf 'hyprpm was not found; HyprGlass was not disabled.\n' >&2
  fi
fi

if command -v hyprctl >/dev/null 2>&1 && [[ -n ${HYPRLAND_INSTANCE_SIGNATURE:-} ]]; then
  hyprctl reload || printf 'Restart Hyprland once to finish uninstalling Velora.\n' >&2
fi

printf 'Velora Liquid Glass integration removed.\n'
if ! $DISABLE_PLUGIN; then
  printf 'HyprGlass was left installed because another theme may use it.\n'
fi
