#!/bin/zsh
# Makes web-sized copies of the generated assets for the app (app/img/).
# Coins: 640px PNG with transparency. Backgrounds: 1080px-wide JPEG. Icons: 180/192/512 plus a padded 512 maskable icon.
cd "$(dirname "$0")"
OUT=../app/img
mkdir -p $OUT
for f in coin-gilded-blank coin-gilded-yes coin-pop-blank coin-oracle-blank coin-oracle-sun coin-oracle-moon \
         coin-copper-blank coin-crypt-blank coin-jade-blank; do
  sips -Z 640 generated/$f.png --out $OUT/$f.png >/dev/null && echo "ok  $f.png"
done
for f in bg-gilded-felt bg-oracle-sky bg-crypt; do
  sips -Z 1600 -s format jpeg -s formatOptions 78 generated/$f.png --out $OUT/$f.jpg >/dev/null && echo "ok  $f.jpg"
done
for s in 180 192 512; do
  sips -z $s $s generated/app-icon.png --out $OUT/icon-$s.png >/dev/null && echo "ok  icon-$s.png"
done
# Android crops icons to a circle, so the maskable copy has extra yellow around the coin.
sips -z 512 512 generated/app-icon-maskable.png --out $OUT/icon-maskable-512.png >/dev/null && echo "ok  icon-maskable-512.png"
du -sh $OUT
