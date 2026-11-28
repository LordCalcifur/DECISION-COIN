#!/bin/zsh
# Renders v2.html pages to PNG images using headless Chrome.
cd "$(dirname "$0")"
mkdir -p v2
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
SRC="file://$PWD/v2.html"
shot() {
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --virtual-time-budget=5000 \
    --window-size="$1" --screenshot="$PWD/v2/$2" "$3" 2>/dev/null
}
shot 1430,1240 1-coin-types.png "$SRC?p=types"
shot 1430,1140 2-themes.png "$SRC?p=themes"
shot 1000,1060 3-library-and-spinner.png "$SRC?p=library"
shot 1340,1010 4-ipad.png "$SRC?p=ipad"
ls -la v2
