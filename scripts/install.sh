#!/bin/sh
# Install ViewForge using non-destructive symbolic links.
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

ensure_available() {
  target=$1
  source=$2
  if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
    return 0
  fi
  if [ -e "$target" ] || [ -L "$target" ]; then
    printf 'Refusing to overwrite existing path: %s\n' "$target" >&2
    exit 1
  fi
}

ensure_available "$config_target" "$config_source"
ensure_available "$launcher_target" "$launcher_source"

printf 'Configuration: %s -> %s\n' "$config_target" "$config_source"
printf 'Launcher:      %s -> %s\n' "$launcher_target" "$launcher_source"

if [ "$dry_run" -eq 1 ]; then
  printf '%s\n' 'Dry run only; no paths changed.'
  exit 0
fi

mkdir -p "$config_home" "$local_bin"

if [ ! -L "$config_target" ]; then
  ln -s "$config_source" "$config_target"
fi
if [ ! -L "$launcher_target" ]; then
  ln -s "$launcher_source" "$launcher_target"
fi

printf '%s\n' 'ViewForge installed. Run: viewforge'

