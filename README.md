# ZENX NEXUS — Pterodactyl 2.0 Theme Pack

**POWER YOUR WORLD. UNLEASH YOUR SERVER.**

This package contains two native Pterodactyl Panel 2.x themes:

- `zenx-cherry` — midnight purple / forest green / cherry pink.
- `zenx-end` — black / violet / dimensional purple.

## Compatibility

Target: **Pterodactyl Panel 2.0.x** (native theme format).

The package uses the official Pterodactyl theme directory format (`theme.json` + `tokens.css`). It does not replace Panel PHP, authentication, permissions, API routes, Wings, or WebSocket console code.

## Important feature boundary

Pterodactyl's native theme manager applies **one theme globally**. It does not provide a per-customer theme selector or persist separate theme preferences for each user. This package therefore provides two installable themes that an administrator can switch between. A per-user switcher requires a separately built and tested Pterodactyl 2.x extension; it is not represented as included here.

The CSS provides lightweight atmospheric gradients, glass-like cards, console framing, and subtle ambient effects. CSS cannot reliably detect each typed console character or create true game-engine particle systems. Those effects require a frontend extension integrated with the supported console UI.

## Install

1. Back up your Panel and test on staging first.
2. Upload and extract this ZIP on the Panel server.
3. From the extracted directory, run:

   ```bash
   sudo bash install.sh /var/www/pterodactyl
   ```

4. Apply one theme:

   ```bash
   cd /var/www/pterodactyl
   php artisan p:theme:list
   php artisan p:theme:apply zenx-cherry
   # or
   php artisan p:theme:apply zenx-end
   ```

5. Hard-refresh the browser.

If your Panel is installed elsewhere, pass its directory as the first argument to `install.sh`.

## Uninstall

```bash
sudo bash uninstall.sh /var/www/pterodactyl
```

The uninstaller removes only the two `zenx-*` theme folders. It does not change the currently applied `public/assets/theme.css`; reset or apply another theme after uninstalling:

```bash
cd /var/www/pterodactyl
php artisan p:theme:reset
```

## Files

```text
themes/
  zenx-cherry/
    theme.json
    tokens.css
  zenx-end/
    theme.json
    tokens.css
install.sh
uninstall.sh
```

## Notes

- Run Artisan commands as the same account/environment used for your Panel installation (commonly from `/var/www/pterodactyl`).
- The installer creates a timestamped backup of any existing `zenx-cherry` or `zenx-end` theme folder.
- This package does not install or modify Wings.
- Always review extension code before installing third-party extensions. Pterodactyl extensions run with Panel-level privileges.
