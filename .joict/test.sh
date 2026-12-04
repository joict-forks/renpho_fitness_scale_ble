#!/usr/bin/env bash
# Upstream has no unit tests: check that every module compiles and the
# manifest is valid JSON.
set -euo pipefail
cd "$1/custom_components/renpho_fitness_scale_ble"
python -m compileall -q .
python -c 'import json; m = json.load(open("manifest.json")); assert m["domain"] == "renpho_fitness_scale_ble"'
