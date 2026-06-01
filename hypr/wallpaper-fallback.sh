#!/usr/bin/env bash
WP_DIR="$HOME/Pictures/wallpapers/matching_colors/1920x1080"
MONITOR="eDP-1"
WALLS=(
  "$WP_DIR/samurai-sunset.jpg"
  "$WP_DIR/beautiful-anime-sakura-landscape-cartoon-scene.jpg"
  "$WP_DIR/hanami-background-illustration.jpg"
  "$WP_DIR/magenta-nature-mystical-landscape.jpg"
  "$WP_DIR/japan-fantasy-landscape.jpg"
  "$WP_DIR/8-bit-graphics-pixels-scene-with-person-sunset.jpg"
  "$WP_DIR/serene-winter-scene.jpg"
  "$WP_DIR/anime-girl-cherry-blossoms.jpg"
  "$WP_DIR/digital-art-beautiful-mountains.jpg"
  "$WP_DIR/beautiful-girl-with-pink-leaves-nami-island-south-korea.jpg"
)
LAST_FILE="$HOME/.cache/last_kawaii_wall.txt"

# Daemon starten falls nicht läuft
pgrep awww-daemon >/dev/null || awww-daemon >/dev/null 2>&1 &
sleep 0.5

# Zufall ohne Wiederholung
while :; do
  RANDOM_WP="${WALLS[$RANDOM % ${#WALLS[@]}]}"
  [ -f "$LAST_FILE" ] && LAST="$(cat "$LAST_FILE")" || LAST=""
  [ "$RANDOM_WP" != "$LAST" ] && break
done
echo "$RANDOM_WP" > "$LAST_FILE"

if [ -f "$RANDOM_WP" ]; then
  awww img "$RANDOM_WP" \
    --outputs "$MONITOR" \
    --transition-type=grow \
    --transition-fps=60 \
    --transition-duration=1.0 \
    --transition-bezier=0.11,0.99,0.43,1.01
  echo "✓ Wallpaper gesetzt: $RANDOM_WP"
else
  echo "✗ Bild nicht gefunden: $RANDOM_WP"
fi
