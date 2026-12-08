# Installation and rollback

## Why an isolated profile?

Neovim chooses its configuration and data directories from `NVIM_APPNAME`.
ViewForge's launcher sets this variable to `viewforge`, so its configuration,
plugins, state, and cache remain separate from normal Neovim:

```text
~/.config/viewforge
~/.local/share/viewforge
~/.local/state/viewforge
~/.cache/viewforge
```

## Install Neovim

ViewForge requires Neovim 0.11 or newer. Obtain a compatible x86_64 release
from the official Neovim project, verify its published checksum, and install it
under a user-controlled location such as `~/.local`. Do not replace a
system-provided Vim package.

Building Neovim from source is outside the default ViewForge setup because it
adds a compiler toolchain and build dependencies.

## Install ViewForge

From the repository root:

```sh
./scripts/check-dependencies.sh
./scripts/install.sh --dry-run
./scripts/install.sh
```

The installer refuses to overwrite an existing file or directory. Move an
existing target aside yourself after inspecting it; this prevents an automated
installer from destroying another configuration.

The first online start bootstraps the plugin manager and plugins:

```sh
viewforge
```

To inspect the built-in configuration without downloads:

```sh
VIEWFORGE_OFFLINE=1 viewforge
```

## Externally managed workspaces

Use the portable root override when a workspace is not rooted by Git or a
compilation database:

```sh
VIEWFORGE_PROJECT_ROOT=/absolute/project/path viewforge
```

Use filesystem safe mode when file creation, deletion, renaming, moving, and
copying must remain under an external tool's control:

```sh
VIEWFORGE_SAFE_MODE=1 viewforge
```

Both options can be combined. They are read from the launching environment and
do not modify project files.

## Classic Vim

ViewForge does not read, edit, or replace `~/.vimrc` or `~/.vim`. It does not
create aliases for `vim` or `vi`. Continue using classic Vim at any time:

```sh
vim file.c
```

## Promote ViewForge later

Only after interactive acceptance should shell defaults be considered:

```sh
export EDITOR=viewforge
export VISUAL=viewforge
```

These lines are examples, not actions performed by the installer. Aliasing
`vim` to `viewforge` is intentionally not part of the project.

## Uninstall

Preview removal:

```sh
./scripts/uninstall.sh --dry-run
```

Remove only links created by the installer:

```sh
./scripts/uninstall.sh
```

The uninstaller preserves downloaded plugins, cache, state, and undo history.
After inspecting their exact paths, those directories may be removed manually
if their contents are no longer needed.

