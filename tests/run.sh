#!/bin/sh
# Run non-mutating repository validation.
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
repo_root=$(dirname "$script_dir")

for script in "$repo_root"/bin/viewforge "$repo_root"/scripts/*.sh "$repo_root"/tests/*.sh; do
  sh -n "$script"
done

for required in \
  README.md \
  config/nvim/init.lua \
  config/nvim/lua/viewforge/init.lua \
  config/nvim/lua/viewforge/project.lua \
  docs/KEYBINDINGS.md; do
  if [ ! -f "$repo_root/$required" ]; then
    printf 'Missing required file: %s\n' "$required" >&2
    exit 1
  fi
done

printf '%s\n' 'Shell and repository structure checks passed.'

if command -v nvim >/dev/null 2>&1; then
  VIEWFORGE_OFFLINE=1 \
    XDG_CONFIG_HOME="$repo_root/config" \
    NVIM_APPNAME=nvim \
    nvim --headless '+lua require("viewforge").setup()' +qa
  printf '%s\n' 'Offline Neovim startup check passed.'
else
  printf '%s\n' 'Neovim is unavailable; headless startup check skipped.'
fi

