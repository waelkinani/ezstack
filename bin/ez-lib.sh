#!/usr/bin/env bash
# Shared helpers for EZStack shell tools. Sourced, not run.
# EZStack by EZBiz, a product line of EZTeck. MIT licensed.

EZ_HOME="${EZSTACK_HOME:-$HOME/.ezstack}"
EZ_STATE="$EZ_HOME/state"
EZ_CONFIG_FILE="$EZ_HOME/config"

ez_die() { printf 'ezstack: %s\n' "$*" >&2; exit 1; }
ez_note() { printf 'ezstack: %s\n' "$*" >&2; }

# Absolute path of the directory that holds this file's bin folder.
ez_bin_dir() { cd "$(dirname "${BASH_SOURCE[0]}")" && pwd; }

ez_config_get() {
  local key="$1" default="${2:-}" line
  if [ -f "$EZ_CONFIG_FILE" ]; then
    line="$(grep -E "^${key}=" "$EZ_CONFIG_FILE" | tail -n 1 || true)"
    if [ -n "$line" ]; then printf '%s\n' "${line#*=}"; return 0; fi
  fi
  printf '%s\n' "$default"
}

# Project root: git top level when inside a repo, otherwise the current folder.
ez_project_root() {
  git rev-parse --show-toplevel 2>/dev/null || pwd
}

ez_notes_dir() {
  local name
  name="$(ez_config_get notes_dir ezstack-notes)"
  printf '%s/%s\n' "$(ez_project_root)" "$name"
}
