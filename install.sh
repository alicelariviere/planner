#!/bin/sh
# Planner for Mac. Installs Planner, or updates it to the latest version. Paste this into Terminal:
#
#   curl -fsSL https://raw.githubusercontent.com/alicelariviere/planner/main/install.sh | sh
#
# It downloads Planner.zip from this repo and runs the installer inside it. Planner and Planner Helper go into the
# Applications folder in your home folder, with no password, and Planner then opens and walks you through setup.
# Everything sits inside main, so nothing runs unless the whole script arrived.

main() {
  set -u
  ZIP_URL="https://raw.githubusercontent.com/alicelariviere/planner/main/Planner.zip"
  fail() { printf '%s\n' "$1" >&2; exit 1; }
  [ "$(uname -s)" = Darwin ] || fail "Planner runs on a Mac."

  D="$HOME/.planner/install"
  rm -rf "$D" && mkdir -p "$D" || fail "Couldn't make a folder for the download."
  echo "Downloading Planner…"
  curl -fsSL --retry 2 "$ZIP_URL?t=$(date +%s)" -o "$D/Planner.zip" ||
    fail "Couldn't download Planner. Check you're online, then paste the line again."
  ditto -x -k "$D/Planner.zip" "$D" && [ -f "$D/Planner/install.sh" ] ||
    fail "The download didn't arrive whole. Paste the line again."
  sh "$D/Planner/install.sh" </dev/null
}

main "$@"
