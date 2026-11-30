#!/bin/sh
# Render the plugin for a given day, in all four layouts, as the 1-bit TRMNL OG shows it.
# usage: testing/render.sh OUT_DIR DATE [both|weekly|daily] [north|south] [daily job index]
# The images end up in OUT_DIR/_build
set -e
[ $# -ge 2 ] || { sed -n '2,4p' "$0"; exit 1; }
out=$1 date=$2 show=${3:-both} hemisphere=${4:-north} daily=$5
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
docker run --rm -v "$out:/plugin" --entrypoint sh trmnl/trmnlp -c "sed -i \"s/(classes || 'screen')/(classes || 'screen screen--1bit screen--ogv2 screen--md')/\" /app/lib/trmnlp/renderer.rb && exec /app/docker-entrypoint.sh build --png"
