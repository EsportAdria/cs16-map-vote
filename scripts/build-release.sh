#!/usr/bin/env bash
# Compiles the plugin and builds the release zip a CS 1.6 server installs from the panel.
# Usage: scripts/build-release.sh <game server image> <version> <output dir>
set -euo pipefail
image=$1 version=$2; mkdir -p "$3"; out=$(realpath "$3")
root=$(realpath "$(dirname "$0")/..")
stage=$(mktemp -d); trap 'rm -rf "$stage"' EXIT
cp -r "$root/cstrike/addons" "$stage/"
base=$stage/addons/amxmodx
mkdir -p "$base/plugins" "$base/scripting/map-vote"
docker run --rm --user "$(id -u):$(id -g)" -v "$base:/plugin" --entrypoint /bin/bash "$image" -ec '
  cp -r /opt/cs16-addons/addons/amxmodx/scripting /tmp/compiler
  cp /plugin/scripting/galileo.sma /tmp/compiler/
  cd /tmp/compiler
  ./amxxpc galileo.sma -o/plugin/plugins/galileo.amxx
  [ -s /plugin/plugins/galileo.amxx ]'
mv "$base/scripting/galileo.sma" "$base/scripting/map-vote/"
cp "$root/LICENSE" "$root/README.md" "$base/scripting/map-vote/"
find "$stage" -exec touch -d "@$(git -C "$root" log -1 --format=%ct)" {} +
zip=$out/cs16-map-vote-$version.zip; rm -f "$zip"
cd "$stage" && find addons -type f | LC_ALL=C sort | zip -q -X "$zip" -@
sha256sum "$zip"; stat -c %s "$zip"
