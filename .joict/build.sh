#!/usr/bin/env bash
# Package the integration the way Home Assistant loads it: a zip whose root is
# the renpho_fitness_scale_ble folder, unpacked into /config/custom_components.
set -euo pipefail
src=$(cd "$1" && pwd)
out=$(mkdir -p "$2" && cd "$2" && pwd)
here=$(cd "$(dirname "$0")" && pwd)
release="$(tr -d '[:space:]' < "$here/base")-joict$(tr -d '[:space:]' < "$here/patch-level")"
cd "$src/custom_components"
zip -q -r -X "$out/renpho_fitness_scale_ble-${release}.zip" renpho_fitness_scale_ble -x '*/__pycache__/*'
echo "zip=$out/renpho_fitness_scale_ble-${release}.zip"
