#!/usr/bin/env bash
# =============================================================================
# 🌸 KawaiiOS - Install Script
# =============================================================================

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$HOME/.config"

echo "🌸 KawaiiOS Dotfiles Installer"
echo "================================"

# Backup
backup() {
    if [ -d "$1" ] || [ -f "$1" ]; then
        echo "  📦 Backup: $1 → $1.bak"
        mv "$1" "$1.bak"
    fi
}

# Configs kopieren
install_config() {
    local src="$DOTFILES_DIR/$1"
    local dst="$CONFIG_DIR/$2"
    echo "  ✓ Installing $2..."
    mkdir -p "$(dirname "$dst")"
    backup "$dst"
    cp -r "$src" "$dst"
}

echo ""
echo "📁 Installing configs..."
install_config "hypr/hyprland.conf"        "hypr/hyprland.conf"
install_config "hypr/kawaii.conf"          "hypr/kawaii.conf"
install_config "hypr/hyprlock.conf"        "hypr/hyprlock.conf"
install_config "hypr/wallpaper-fallback.sh" "hypr/wallpaper-fallback.sh"
install_config "waybar/config"             "waybar/config"
install_config "waybar/style.css"          "waybar/style.css"
install_config "waybar/scripts"            "waybar/scripts"
install_config "wofi/config"               "wofi/config"
install_config "wofi/style.css"            "wofi/style.css"
install_config "kitty/kitty.conf"          "kitty/kitty.conf"
install_config "swaync/config.json"        "swaync/config.json"
install_config "swaync/style.css"          "swaync/style.css"
install_config "fastfetch/config.jsonc"    "fastfetch/config.jsonc"
install_config "fastfetch/minimal.jsonc"   "fastfetch/minimal.jsonc"
install_config "fastfetch/scripts"         "fastfetch/scripts"
install_config "fastfetch/cherry_tree.png" "fastfetch/cherry_tree.png"
install_config "btop/btop.conf"            "btop/btop.conf"
install_config "btop/themes"               "btop/themes"
install_config "cava/config"               "cava/config"
install_config "nvim/init.lua"             "nvim/init.lua"
install_config "gtk-3.0/settings.ini"      "gtk-3.0/settings.ini"
install_config "gtk-4.0/settings.ini"      "gtk-4.0/settings.ini"
install_config "starship.toml"             "../.config/starship.toml"

echo ""
echo "⭐ Starship..."
cp "$DOTFILES_DIR/starship/starship.toml" "$HOME/.config/starship.toml"

echo ""
echo "🔒 SDDM Theme..."
sudo cp "$DOTFILES_DIR/sddm/theme.conf" /usr/share/sddm/themes/sugar-candy/theme.conf

echo ""
echo "🦊 Firefox userChrome..."
FIREFOX_PROFILE=$(find ~/.mozilla/firefox -name "prefs.js" | head -1 | xargs dirname)
if [ -n "$FIREFOX_PROFILE" ]; then
    mkdir -p "$FIREFOX_PROFILE/chrome"
    cp "$DOTFILES_DIR/firefox/userChrome.css" "$FIREFOX_PROFILE/chrome/"
    echo "  ✓ Installed to $FIREFOX_PROFILE/chrome/"
else
    echo "  ⚠ No Firefox profile found, skipping"
fi

echo ""
echo "🎵 Wallpapers..."
mkdir -p "$HOME/Pictures/wallpapers/matching_colors/1920x1080"
cp "$DOTFILES_DIR/extras/wallpapers/"* "$HOME/Pictures/wallpapers/matching_colors/1920x1080/"

echo ""
echo "🌸 Permissions..."
chmod +x "$CONFIG_DIR/hypr/wallpaper-fallback.sh"
chmod +x "$CONFIG_DIR/waybar/scripts/"*.sh
chmod +x "$CONFIG_DIR/fastfetch/scripts/"*.sh

echo ""
echo "✅ KawaiiOS installed successfully!"
echo "   Please log out and back in to apply all changes."
echo ""
echo "🌸 Wake up, Samurai."
