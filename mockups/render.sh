#!/bin/zsh
# Renders mockups.html to PNG images using headless Chrome.
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
SRC="file://$PWD/mockups.html"
shot() {
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --virtual-time-budget=5000 \
    --window-size="$1" --screenshot="$PWD/$2" "$3" 2>/dev/null
}
shot 1520,1060 0-all-directions.png "$SRC"
shot 1020,1060 1-gilded-table.png "$SRC?d=A"
shot 1020,1060 2-pop-toss.png "$SRC?d=B"
shot 1020,1060 3-night-oracle.png "$SRC?d=C"
ls -la *.png
