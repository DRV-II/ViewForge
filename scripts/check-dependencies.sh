#!/bin/sh
# Report ViewForge dependencies without installing or changing anything.
set -eu

status=0

check_required() {
  name=$1
  if command -v "$name" >/dev/null 2>&1; then
    printf '%-12s %s\n' "$name" "$(command -v "$name")"
  else
    printf '%-12s %s\n' "$name" 'MISSING (required)'
    status=1
  fi
}

check_optional() {
  name=$1
  purpose=$2
  if command -v "$name" >/dev/null 2>&1; then
    printf '%-12s %s\n' "$name" "$(command -v "$name")"
  else
    printf '%-12s MISSING (optional: %s)\n' "$name" "$purpose"
  fi
}

check_required nvim
check_required git
check_optional rg 'project text search'
check_optional clangd 'C and C++ language intelligence'
check_optional ctags 'fallback tag navigation'
check_optional gdb 'terminal debugging'

if command -v nvim >/dev/null 2>&1; then
  version=$(nvim --version | sed -n '1p')
  printf '\n%s\n' "$version"
  if nvim --clean --headless "+lua if vim.fn.has('nvim-0.11') ~= 1 then vim.cmd('cquit 1') end" +qa >/dev/null 2>&1; then
    printf '%s\n' 'Neovim API: compatible (0.11 or newer)'
  else
    printf '%s\n' 'Neovim API: INCOMPATIBLE (0.11 or newer required)'
    status=1
  fi
fi

exit "$status"

