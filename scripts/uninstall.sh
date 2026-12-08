#!/bin/sh
# Remove only symbolic links created by the ViewForge installer.
set -eu

dry_run=0
if [ "${1:-}" = '--dry-run' ]; then
  dry_run=1
elif [ "$#" -ne 0 ]; then
  printf 'Usage: %s [--dry-run]\n' "$0" >&2
  exit 2
fi

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
repo_root=$(dirname "$script_dir")
config_home=${XDG_CONFIG_HOME:-"$HOME/.config"}
local_bin=${VIEWFORGE_BIN_DIR:-"$HOME/.local/bin"}
config_target=$config_home/viewforge
launcher_target=$local_bin/viewforge
config_source=$repo_root/config/nvim
launcher_source=$repo_root/bin/viewforge

remove_owned_link() {
  target=$1
  source=$2
  if [ ! -L "$target" ]; then
    printf 'Not installed: %s\n' "$target"
    return
  fi
  if [ "$(readlink "$target")" != "$source" ]; then
    printf 'Preserving link not owned by this checkout: %s\n' "$target" >&2
    return
  fi
  if [ "$dry_run" -eq 1 ]; then
    printf 'Would remove: %s\n' "$target"
  else
    rm "$target"
    printf 'Removed: %s\n' "$target"
  fi
}

remove_owned_link "$config_target" "$config_source"
remove_owned_link "$launcher_target" "$launcher_source"

printf '%s\n' 'Plugin data, cache, state, and undo history were preserved.'

