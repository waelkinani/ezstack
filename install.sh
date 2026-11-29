#!/usr/bin/env bash
# EZStack one-line install for macOS and Linux (also works in Git Bash on Windows):
#   curl -fsSL https://raw.githubusercontent.com/waelkinani/ezstack/main/install.sh | bash
# Options go after "bash -s --", for example:
#   curl -fsSL https://raw.githubusercontent.com/waelkinani/ezstack/main/install.sh | bash -s -- --no-guards
#
# What it does, and nothing else:
#   1. Clones EZStack into ~/ezstack with git (or runs git pull if it is already there).
#      Set EZSTACK_DIR to use another folder.
#   2. Runs "bash setup" from that folder.
# The only network use is git clone or git pull from github.com.
# EZStack by EZBiz, a product line of EZTeck. MIT licensed.
set -euo pipefail

main() {
  local repo="https://github.com/waelkinani/ezstack.git"
  local dir="${EZSTACK_DIR:-$HOME/ezstack}"
  echo "EZStack install"
  if ! command -v git >/dev/null 2>&1; then
    echo "git is not installed. Install it first:"
    echo "  macOS: run  xcode-select --install"
    echo "  Linux: use your package manager, for example  sudo apt install git"
    exit 1
  fi
  if [ -d "$dir/.git" ]; then
    echo "Updating $dir"
    git -C "$dir" pull --ff-only
  elif [ -e "$dir" ]; then
    echo "$dir already exists and is not an EZStack clone. Move it, or set EZSTACK_DIR to another folder."
    exit 1
  else
    echo "Downloading EZStack into $dir"
    git clone --depth 1 "$repo" "$dir"
  fi
  local rc=0
  bash "$dir/setup" "$@" || rc=$?
  echo
  echo "EZStack source folder: $dir (keep it; to update later, run the same install line again)"
  exit $rc
}

# Everything runs from main, so a half-downloaded script does nothing.
main "$@"
