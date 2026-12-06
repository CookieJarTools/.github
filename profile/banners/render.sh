#!/usr/bin/env bash
# Renders banner.html to one PNG for each app that has no banner of its own, with headless Firefox.
#
#   profile/banners/render.sh
#
# Laid out at 1280x640 and drawn at 2x, so each stays sharp on high-DPI screens. A throwaway
# Firefox profile keeps your own profile out of it.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)

for app in voxear launcher voxbase thejar graphite; do
  profile=$(mktemp -d)
  firefox --headless --no-remote --profile "$profile" --window-size=2560,1280 \
    --screenshot "$here/$app.png" "file://$here/banner.html#$app" > /dev/null 2>&1
  rm -rf "$profile"
  echo "Wrote $app.png"
done
