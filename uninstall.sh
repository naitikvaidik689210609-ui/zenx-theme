#!/usr/bin/env bash
set -euo pipefail
PANEL_DIR="${1:-/var/www/pterodactyl}"
if [[ ! -f "$PANEL_DIR/artisan" ]]; then
  echo "ERROR: '$PANEL_DIR' does not look like a Pterodactyl Panel directory." >&2
  exit 1
fi
rm -rf "$PANEL_DIR/themes/zenx-cherry" "$PANEL_DIR/themes/zenx-end"
echo "Removed ZENX theme source folders."
echo "To restore the built-in theme, run:"
echo "  cd '$PANEL_DIR' && php artisan p:theme:reset"
