#!/usr/bin/env bash
set -euo pipefail

GODOT_VERSION="4.8-stable"
BASE_URL="https://downloads.godotengine.org/?flavor=stable&platform"
ENGINE_ZIP="Godot_v4.8-stable_linux.x86_64.zip"
TEMPLATES_TPZ="Godot_v4.8-stable_export_templates.tpz"
TOOLS_DIR="${RUNNER_TEMP:-/tmp}/godot-web-export"
TEMPLATE_DIR="$HOME/.local/share/godot/export_templates/4.8.stable"

mkdir -p "$TOOLS_DIR" "$TEMPLATE_DIR" build/web

curl -fL "$BASE_URL=linux.64&slug=linux.x86_64.zip&version=4.8" -o "$TOOLS_DIR/godot.zip"
unzip -oq "$TOOLS_DIR/godot.zip" -d "$TOOLS_DIR/engine"
GODOT_BIN="$(find "$TOOLS_DIR/engine" -maxdepth 1 -type f -name 'Godot_v4.8-stable_linux.x86_64' -print -quit)"
if [ -z "$GODOT_BIN" ]; then
  echo "Godot 4.8 Linux executable was not found in the downloaded archive." >&2
  exit 1
fi
chmod +x "$GODOT_BIN"

curl -fL "$BASE_URL=templates&slug=export_templates.tpz&version=4.8" -o "$TOOLS_DIR/templates.tpz"
unzip -oq "$TOOLS_DIR/templates.tpz" -d "$TOOLS_DIR/templates"
if [ -d "$TOOLS_DIR/templates/templates" ]; then
  cp -a "$TOOLS_DIR/templates/templates/." "$TEMPLATE_DIR/"
else
  echo "Unexpected Godot export-template archive layout." >&2
  find "$TOOLS_DIR/templates" -maxdepth 3 -type f | head -40
  exit 1
fi

"$GODOT_BIN" --headless --path . --editor --quit
"$GODOT_BIN" --headless --path . --export-release "Web" build/web/index.html

test -s build/web/index.html
echo "Godot Web export completed."
