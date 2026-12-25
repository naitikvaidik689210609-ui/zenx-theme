# 🌸 ZENX NEXUS

### POWER YOUR WORLD. UNLEASH YOUR SERVER.

\<p align="center">
&#x20; \<img src="[https://img.shields.io/badge/ZENX-NEXUS-9B5DE5?style=for-the-badge&logo=github&logoColor=white](https://img.shields.io/badge/ZENX-NEXUS-9B5DE5?style=for-the-badge\&logo=github\&logoColor=white)" />
&#x20; \<img src="[https://img.shields.io/badge/Pterodactyl-Panel-purple?style=for-the-badge](https://img.shields.io/badge/Pterodactyl-Panel-purple?style=for-the-badge)" />
&#x20; \<img src="[https://img.shields.io/badge/Themes-2-FF69B4?style=for-the-badge](https://img.shields.io/badge/Themes-2-FF69B4?style=for-the-badge)" />
&#x20; \<img src="[https://img.shields.io/badge/Installer-One--Click-success?style=for-the-badge](https://img.shields.io/badge/Installer-One--Click-success?style=for-the-badge)" />
\</p>

\<p align="center">
&#x20; A beautiful dual-theme visual experience for Pterodactyl Panel.
\</p>

\<p align="center">
&#x20; \<b>Cherry Blossom 🌸 | End Dimension 🌌\</b>
\</p>

---

# ✨ ABOUT THE PROJECT

**ZENX NEXUS** is a premium visual theme pack designed to transform the appearance of your Pterodactyl Panel.

It introduces two unique visual experiences inspired by Minecraft environments.

Whether you love the peaceful beauty of Cherry Blossom or the mysterious atmosphere of the End Dimension, ZENX NEXUS gives your server panel a fresh appearance.

## 🎨 AVAILABLE THEMES

### 🌸 1. ZENX CHERRY BLOSSOM

A beautiful, atmospheric theme inspired by Minecraft Cherry Grove.

**Features and design:**

- Midnight purple backgrounds
- Cherry pink and lavender accents
- Forest-inspired green colors
- Atmospheric gradients
- Elegant interface styling
- Cherry Blossom-inspired appearance

**Theme ID:** `zenx-cherry`

\<p align="center">
&#x20; \<img src="assets/cherry-blossom-preview\.png" width="100%" alt="ZENX Cherry Blossom Theme Preview">
\</p>

---

### 🌌 2. ZENX END DIMENSION

A dark and mysterious theme inspired by Minecraft's End Dimension.

**Features and design:**

- Deep black backgrounds
- Purple and violet accents
- Dimensional atmosphere
- Glowing interface styling
- Dark visual appearance
- Futuristic-inspired colors

**Theme ID:** `zenx-end`

\<p align="center">
&#x20; \<img src="assets/end-dimension-preview\.png" width="100%" alt="ZENX End Dimension Theme Preview">
\</p>

---

# 🚀 INSTALLATION

## ⚡ ONE-CLICK INSTALLATION

Install ZENX NEXUS directly from GitHub using one command.

### Requirements

- Linux VPS
- Working Pterodactyl Panel
- Bash
- curl
- tar
- sudo/root access
- Compatible Pterodactyl theme manager

### Installation Command

Copy and paste this command into your VPS terminal:

```bash
sudo bash -c 'set -e; D=$(mktemp -d); trap "rm -rf \"$D\"" EXIT; echo "Downloading ZENX NEXUS..."; curl -fsSL https://github.com/naitikvaidik689210609-ui/zenx-theme/archive/refs/heads/main.tar.gz | tar -xz -C "$D" --strip-components=1; echo "Installing themes..."; bash "$D/install.sh" /var/www/pterodactyl; echo "ZENX NEXUS installation complete!"'
```

### What does the installer do?

1. Downloads the latest repository from GitHub.
2. Extracts the installation package.
3. Runs the ZENX installation script.
4. Installs Cherry Blossom and End Dimension themes.
5. Removes temporary downloaded files.

---

# 🎭 APPLY YOUR THEME

After installation, select your preferred theme.

### 🌸 Apply Cherry Blossom

```bash
cd /var/www/pterodactyl
php artisan p:theme:apply zenx-cherry
```

### 🌌 Apply End Dimension

```bash
cd /var/www/pterodactyl
php artisan p:theme:apply zenx-end
```

### View Installed Themes

```bash
cd /var/www/pterodactyl
php artisan p:theme:list
```

Refresh your browser after applying a theme.

---

# 🗑️ UNINSTALLATION

Want to remove ZENX NEXUS?

Use the one-click uninstaller.

### One-Click Uninstallation Command

```bash
sudo bash -c 'set -e; read -r -p "Are you sure you want to uninstall ZENX NEXUS? (yes/no): " A; [ "$A" = "yes" ] || exit 0; D=$(mktemp -d); trap "rm -rf \"$D\"" EXIT; echo "Downloading uninstaller..."; curl -fsSL https://github.com/naitikvaidik689210609-ui/zenx-theme/archive/refs/heads/main.tar.gz | tar -xz -C "$D" --strip-components=1; bash "$D/uninstall.sh" /var/www/pterodactyl; cd /var/www/pterodactyl; php artisan p:theme:reset; echo "ZENX NEXUS removed successfully!"'
```

### What does the uninstaller do?

1. Asks for confirmation.
2. Downloads the latest uninstaller.
3. Removes ZENX theme folders.
4. Resets the active theme to the default Panel theme.
5. Cleans temporary files.

**Important:** Review the uninstaller script before running it. Keep a backup of your Panel and theme configuration.

---

# 📁 PROJECT STRUCTURE

```text
zenx-theme/
│
├── themes/
│   ├── zenx-cherry/
│   │   ├── theme.json
│   │   └── tokens.css
│   │
│   └── zenx-end/
│       ├── theme.json
│       └── tokens.css
│
├── assets/
│   ├── cherry-blossom-preview.png
│   └── end-dimension-preview.png
│
├── install.sh
├── uninstall.sh
└── README.md
```

---

# ⚙️ CONFIGURATION

Default Pterodactyl installation directory:

```text
/var/www/pterodactyl
```

If your Panel is installed in another directory, replace `/var/www/pterodactyl` in the commands with your actual Panel directory.

### Reset to Default Theme

```bash
cd /var/www/pterodactyl
php artisan p:theme:reset
```

---

# 🛠️ TROUBLESHOOTING

### Theme is not showing?

Run:

```bash
cd /var/www/pterodactyl
php artisan p:theme:list
```

### Theme is not applying?

Check that your Panel supports the native theme manager and that the theme files were installed correctly.

### Website still showing old styling?

- Hard refresh your browser.
- Clear browser cache.
- Check the Panel installation logs.
- Verify the active theme.

### Installation failed?

Check:

- Correct Panel directory.
- File permissions.
- PHP compatibility.
- Repository availability.
- Installer output.

---

# 🔐 COMPATIBILITY

ZENX NEXUS is designed for the native Pterodactyl Panel theme format.

The theme pack focuses on visual customization.

It does not replace:

- Pterodactyl authentication
- Server permissions
- Wings daemon
- Server APIs
- WebSocket console functionality
- Existing server management features

**Note:** Native themes are applied globally. A cross-device per-user theme selector, custom dashboard, advanced console effects and functional add-ons require a separate extension implementation; they are not included simply by installing these CSS themes.

Always test on a staging Panel before production installation.

---

# 💜 SUPPORT & CONTRIBUTIONS

Found a bug? Have an idea for a new theme?

Open an issue or submit a pull request in the repository.

**GitHub Repository:**

[https://github.com/naitikvaidik689210609-ui/zenx-theme](https://github.com/naitikvaidik689210609-ui/zenx-theme)

---

\<p align="center">   \<b>🌸 ZENX NEXUS 🌌\</b>   \<br>   POWER YOUR WORLD. UNLEASH YOUR SERVER.   \<br>\<br>   Made for the Pterodactyl community. \</p>
