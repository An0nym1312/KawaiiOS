<div align="center">

# 🌸 KawaiiOS

**A kawaii-inspired Hyprland rice for Arch Linux**

*Pink skies. Purple nights. Neon terminals.*

![Desktop](assets/screenshots/desktop.png)

[![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)](https://archlinux.org)
[![Hyprland](https://img.shields.io/badge/Hyprland-58E1FF?style=for-the-badge&logo=wayland&logoColor=black)](https://hyprland.org)
[![License: MIT](https://img.shields.io/badge/License-MIT-fb5abb?style=for-the-badge)](LICENSE)

</div>

---

## 🎨 Color Palette

| Role | Hex | Preview |
|------|-----|---------|
| Pink (Primary) | `#fb5abb` | ![](https://placehold.co/20x20/fb5abb/fb5abb) |
| Purple | `#7c5cff` | ![](https://placehold.co/20x20/7c5cff/7c5cff) |
| Cyan | `#4de6ff` | ![](https://placehold.co/20x20/4de6ff/4de6ff) |
| Gold | `#fcbf5f` | ![](https://placehold.co/20x20/fcbf5f/fcbf5f) |
| Background | `#120a1a` | ![](https://placehold.co/20x20/120a1a/120a1a) |
| Surface | `#1a1525` | ![](https://placehold.co/20x20/1a1525/1a1525) |
| Text | `#f5eaff` | ![](https://placehold.co/20x20/f5eaff/f5eaff) |
| Muted | `#caa6ff` | ![](https://placehold.co/20x20/caa6ff/caa6ff) |

---

## 📸 Screenshots

<details>
<summary>🖥️ Desktop</summary>

![Desktop](assets/screenshots/desktop.png)

</details>

<details>
<summary>💻 Dev Workspace (WS2)</summary>

![Dev](assets/screenshots/dev.png)

</details>

<details>
<summary>🎵 Media Workspace (WS3)</summary>

![Media](assets/screenshots/media.png)

</details>

<details>
<summary>⚡ Fastfetch</summary>

![Fastfetch](assets/screenshots/fastfetch.png)

</details>

<details>
<summary>🔍 Wofi Launcher</summary>

![Wofi](assets/screenshots/wofi.png)

</details>

<details>
<summary>🔔 Notification Center</summary>

![Swaync](assets/screenshots/notification_center.png)

</details>

<details>
<summary>🔒 Lockscreen</summary>

![Hyprlock](assets/screenshots/hyprlock.png)

</details>

---

## 🛠️ Stack

| Category | Tool |
|----------|------|
| WM | [Hyprland](https://hyprland.org) |
| Bar | [Waybar](https://github.com/Alexays/Waybar) |
| Launcher | [Wofi](https://hg.sr.ht/~scoopta/wofi) |
| Terminal | [Kitty](https://sw.kovidgoyal.net/kitty/) |
| Shell Prompt | [Starship](https://starship.rs) |
| Notifications | [SwayNC](https://github.com/ErikReider/SwayNotificationCenter) |
| Lockscreen | [Hyprlock](https://github.com/hyprwm/hyprlock) |
| Idle Daemon | [Hypridle](https://github.com/hyprwm/hypridle) |
| Wallpaper | [awww](https://github.com/hyprwm/hyprpaper) |
| Fetch | [Fastfetch](https://github.com/fastfetch-cli/fastfetch) |
| Editor | [Neovim](https://neovim.io) |
| File Manager | [Thunar](https://docs.xfce.org/xfce/thunar/start) |
| Music | [Spotify](https://spotify.com) + [Spicetify](https://spicetify.app) |
| GTK Theme | [Catppuccin Mocha Pink](https://github.com/catppuccin/gtk) |
| Icons | [Papirus Dark](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme) |
| Cursor | [Bibata Modern Ice](https://github.com/ful1e5/Bibata_Cursor) |
| Login | [SDDM](https://github.com/sddm/sddm) + [Sugar Candy](https://framagit.org/MarianArlt/sddm-sugar-candy) |
| Audio Visualizer | [Cava](https://github.com/karlstav/cava) |
| System Monitor | [Btop](https://github.com/aristocratos/btop) |

---

## 📦 Installation

### Prerequisites

Make sure you have all required packages installed:

```bash
yay -S --needed - < packages.txt
```

### Install Dotfiles

```bash
git clone https://github.com/An0nym1312/KawaiiOS.git
cd KawaiiOS
chmod +x install.sh
./install.sh
```

### Post-Install Steps

**1. Firefox userChrome**
In Firefox, go to `about:config` and set:
```
toolkit.legacyUserProfileCustomizations.stylesheets = true
```
Then restart Firefox.

**2. Spicetify**
```bash
sudo chmod -R 777 /opt/spotify/
spicetify backup apply
```

**3. SDDM Wallpaper**
Copy your preferred wallpaper to:
```bash
sudo cp extras/wallpapers/hanami-background-illustration.jpg \
  /usr/share/sddm/themes/sugar-candy/Backgrounds/
```

**4. GTK Theme**
```bash
papirus-folders -C pink --theme Papirus-Dark
```

**5. Wallpapers**
Copy wallpapers to your Pictures folder:
```bash
mkdir -p ~/Pictures/wallpapers/matching_colors/1920x1080
cp extras/wallpapers/* ~/Pictures/wallpapers/matching_colors/1920x1080/
```

---

## 🗂️ Structure

```
KawaiiOS/
├── hypr/               # Hyprland, Hyprlock, Hypridle
├── waybar/             # Bar config + scripts
├── wofi/               # Launcher
├── kitty/              # Terminal
├── starship/           # Shell prompt
├── swaync/             # Notifications
├── fastfetch/          # System fetch + scripts + logo
├── btop/               # System monitor + theme
├── cava/               # Audio visualizer
├── nvim/               # Editor
├── firefox/            # userChrome.css
├── gtk-3.0/            # GTK3 settings
├── gtk-4.0/            # GTK4 settings
├── sddm/               # Login screen theme
├── extras/
│   ├── wallpapers/     # All wallpapers
│   └── logos/          # All fastfetch logos
├── assets/
│   └── screenshots/    # README screenshots
├── install.sh          # Automated installer
└── packages.txt        # Required packages
```

---

## ⌨️ Keybindings

| Key | Action |
|-----|--------|
| `SUPER + UMSCHALT + ENTER` | Open terminal |
| `SUPER + C` | Close window |
| `SUPER + R` | Open launcher (Wofi) |
| `SUPER + E` | Open file manager |
| `SUPER + B` | Open browser |
| `SUPER + L` | Lock screen |
| `SUPER + V` | Toggle floating |
| `SUPER + N` | Open NVIM |
| `SUPER + T` | Open Btop |
| `SUPER + 1-6` | Switch workspace |
| `SUPER + UMSCHALTTASTE + 1-6` | Move window to workspace |
| `SUPER + Print` | Screenshot (region) |
| `SUPER + arrows` | Move focus |

---

## 🌸 Credits

- Wallpapers sourced from various artists — all credit to the original creators
- Inspired by the r/unixporn community
- Built with love, caffeine, and way too many config reloads

---

<div align="center">

*Wake up, Samurai. We have a city to rice.*

🌸

</div>
