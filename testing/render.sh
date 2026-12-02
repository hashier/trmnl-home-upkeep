#!/bin/sh
# Render the plugin for a given day, in all four layouts.
# usage: [SCREEN=og] testing/render.sh OUT_DIR DATE [both|weekly|daily] [north|south] [daily job index]
# SCREEN: og (1-bit, default), og-2bit, og-portrait, x, x-1bit, x-portrait,
#         wide (16:9, 800x450), short (Inkplate 5.2, 1067x600), kindle (Kindle 2024, 800x480 at
#         0.8 scale), palma (Boox Palma, 824x412), playdate (400x240)
# The images end up in OUT_DIR/_build
set -e
[ $# -ge 2 ] || { sed -n '2,6p' "$0"; exit 1; }
out=$1 date=$2 show=${3:-both} hemisphere=${4:-north} daily=$5
case ${SCREEN:-og} in
  og) classes="screen--1bit screen--ogv2 screen--md" size="800 480" depth=1 ;;
  og-2bit) classes="screen--2bit screen--ogv2 screen--md" size="800 480" depth=2 ;;
  og-portrait) classes="screen--1bit screen--ogv2 screen--md screen--portrait" size="480 800" depth=1 ;;
  x) classes="screen--4bit screen--v2 screen--lg screen--density-2x" size="1872 1404" depth=4 ;;
  x-portrait) classes="screen--4bit screen--v2 screen--lg screen--density-2x screen--portrait" size="1404 1872" depth=4 ;;
  x-1bit) classes="screen--1bit screen--v2 screen--lg screen--density-2x" size="1872 1404" depth=1 ;;
  wide) classes="screen--1bit screen--generic_16_9 screen--md screen--density-2x" size="1920 1080" depth=1 ;;
  short) classes="screen--2bit screen--inkplate_5_2 screen--lg screen--density-1x" size="1280 720" depth=2 ;;
  kindle) classes="screen--4bit screen--amazon_kindle_2024 screen--sm screen--density-2x" size="1400 840" depth=4 ;;
  palma) classes="screen--4bit screen--palma screen--md screen--density-2x" size="1648 824" depth=4 ;;
  playdate) classes="screen--1bit screen--playdate screen--md screen--density-1x" size="400 240" depth=1 ;;
  *) echo "unknown SCREEN $SCREEN"; exit 1 ;;
esac
src=$(cd "$(dirname "$0")/../plugin" && pwd)
[ ! -e "$out" ] || { echo "$out exists"; exit 1; }
mkdir -p "$out" && out=$(cd "$out" && pwd)
cp -R "$src/." "$out/"
cat > "$out/.trmnlp.yml" <<Y
---
watch: []
custom_fields:
  show: $show
  hemisphere: $hemisphere
variables:
  trmnl:
    user:
      utc_offset: 0
Y
markup="$out/src/shared.liquid"
sed "s/\"now\" | date: \"%s\"/\"${date}T12:00:00Z\" | date: \"%s\"/" "$markup" > "$markup.tmp" && mv "$markup.tmp" "$markup"
if [ -n "$daily" ]; then
  sed "s/daily_jobs\[daily_index\]/daily_jobs[$daily]/" "$markup" > "$markup.tmp" && mv "$markup.tmp" "$markup"
fi
# trmnlp build sets no device classes, so greys and 1-bit rules would be missing
docker run --rm -v "$out:/plugin" --entrypoint sh trmnl/trmnlp -c "sed -i \"s/(classes || 'screen')/(classes || 'screen $classes')/\" /app/lib/trmnlp/renderer.rb && exec /app/docker-entrypoint.sh build --png --width ${size% *} --height ${size#* } --color-depth $depth"
