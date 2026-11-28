#!/bin/zsh
# Renders v3.html (mockups built with the Higgsfield assets) to PNG images.
cd "$(dirname "$0")"
mkdir -p v3
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
SRC="file://$PWD/v3.html"
shot() {
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
    --virtual-time-budget=10000 --window-size="$1" --screenshot="$PWD/v3/$2" "$3" 2>/dev/null
}
shot 1450,1060 1-themes-gilded-oracle-pop.png "$SRC?p=themes1"
shot 1450,1060 2-themes-copper-porcelain-jade.png "$SRC?p=themes2"
shot 1450,1060 3-library-spinner-result.png "$SRC?p=flows"
shot 1340,1010 4-ipad.png "$SRC?p=ipad"
ls -la v3
