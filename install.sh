#!/usr/bin/env bash
set -euo pipefail

PANEL_DIR="${1:-/var/www/pterodactyl}"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
THEMES_SRC="${SCRIPT_DIR}/themes"

if [[ ! -d "$PANEL_DIR" || ! -f "$PANEL_DIR/artisan" ]]; then
  echo "ERROR: '$PANEL_DIR' does not look like a Pterodactyl Panel directory (artisan missing)." >&2
  exit 1
fi
if [[ ! -d "$THEMES_SRC/zenx-cherry" || ! -d "$THEMES_SRC/zenx-end" ]]; then
  echo "ERROR: Theme source folders are missing." >&2
  exit 1
fi

mkdir -p "$PANEL_DIR/themes"
STAMP="$(date +%Y%m%d-%H%M%S)"
for theme in zenx-cherry zenx-end; do
  if [[ -e "$PANEL_DIR/themes/$theme" ]]; then
    cp -a "$PANEL_DIR/themes/$theme" "$PANEL_DIR/themes/${theme}.backup-${STAMP}"
    echo "Backed up existing $theme to themes/${theme}.backup-${STAMP}"
  fi
  rm -rf "$PANEL_DIR/themes/$theme"
  cp -a "$THEMES_SRC/$theme" "$PANEL_DIR/themes/$theme"
done

echo
echo "ZENX NEXUS themes installed."
echo "Next:"
echo "  cd '$PANEL_DIR'"
echo "  php artisan p:theme:list"
echo "  php artisan p:theme:apply zenx-cherry"
echo "  # or: php artisan p:theme:apply zenx-end"
