#!/bin/sh
# Installs the two pinned programs the release needs into the given folder, each checked against its
# SHA-256: SolidCraft's command line and wasm-tools. The versions, the sums and the work are those of
# tools/solidcraft-cli in CamCraftLabs, so that every plugin is tested with one SolidCraft
# (CamCraftLabs#1338). In the plugin's own repository this runs after the release workflow has checked
# out the CamCraftLabs commit of source.toml, into src/. Original script.
set -eu

here=$(cd "$(dirname "$0")" && pwd)
case "$here" in
  */release/solidcraft-*/repo/ci) labs=$here/../../../.. ;; # the template, in CamCraftLabs itself
  *) labs=$here/../src ;;
esac
exec sh "$labs/tools/solidcraft-cli/install.sh" "$@"
