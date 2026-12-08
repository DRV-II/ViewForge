# ViewForge

**A portable VS Code-like development environment for Neovim.**

ViewForge provides the everyday workflows normally expected from VS Code while
preserving Vim's modal editing and keeping source-control actions explicit. It
is installed as an isolated Neovim profile: the `viewforge` command does not
replace `vim`, `nvim`, `vi`, `$EDITOR`, or `$VISUAL`.

## Current scope

- File explorer with create, rename, move, copy, and delete operations
- File, text, buffer, help, command, and diagnostic search
- C/C++ completion and navigation through the existing `clangd`
- Completion, hover, signature help, rename, code actions, and diagnostics
- Integrated terminal
- Status line, buffer line, keybinding hints, comments, and automatic pairs
- Git signs and status information for valid Git worktrees
- Optional navigation-only filesystem safe mode
- Project-root override for non-Git and externally managed workspaces
- No format-on-save, automatic build, or automatic test execution

Tree-sitter parsers, debugger adapters, test adapters, formatters, AI services,
and additional language servers are deliberately deferred until their external
dependencies are reviewed and approved.

## Requirements

- Linux x86_64
- Neovim 0.11 or newer
- Git
- `ripgrep` for project text search
- `clangd` for C/C++ intelligence
- A terminal with true-color support is recommended
- A Nerd Font is optional; ViewForge works without icons

Run the dependency report before installing:

```sh
./scripts/check-dependencies.sh
```

## Safe installation

The installer creates two symbolic links:

```text
~/.config/viewforge  -> <repository>/config/nvim
~/.local/bin/viewforge -> <repository>/bin/viewforge
```

Preview the operation first:

```sh
./scripts/install.sh --dry-run
```

Install after reviewing the paths:

```sh
./scripts/install.sh
```

Make sure `~/.local/bin` is on `PATH`, then start the isolated profile:

```sh
viewforge
```

On first start, ViewForge asks Git to download `lazy.nvim`, which then downloads
the declared plugins. Use `VIEWFORGE_OFFLINE=1 viewforge` to prevent network
bootstrap and start with only the built-in configuration.

ViewForge never changes the existing [classic Vim configuration](docs/INSTALL.md#classic-vim).

## Portable workspace controls

ViewForge does not depend on a particular source-control system or project
layout. Two optional environment variables adapt it to externally managed
workspaces without adding vendor-specific logic:

```sh
VIEWFORGE_PROJECT_ROOT=/absolute/project/path viewforge
VIEWFORGE_SAFE_MODE=1 viewforge
```

`VIEWFORGE_PROJECT_ROOT` supplies the root used by language tooling when no
compilation database or valid Git root is suitable. `VIEWFORGE_SAFE_MODE` makes
the file explorer navigation-only by blocking create, delete, rename, move,
copy, and paste actions. It does not prevent deliberate edits and saves in the
current buffer.

The terminal inherits the environment and working directory of the launching
shell. ViewForge does not automatically run source-control, build, format, or
test commands.

## First commands

| Action | Key |
|---|---|
| Find file | `Ctrl-P` or `<Space>ff` |
| Search project text | `<Space>fg` |
| Toggle explorer | `Ctrl-B` or `<Space>e` |
| Command palette | `<Space>fc` |
| Toggle terminal | `Ctrl-\` or `<Space>tt` |
| Go to definition | `F12` or `gd` |
| Find references | `Shift-F12` or `gr` |
| Rename symbol | `F2` or `<Space>rn` |
| Code action | `<Space>ca` |
| Diagnostics | `<Space>xx` |
| Explain current context | `:ViewForgeContext` |
| Health report | `:checkhealth viewforge` |

See [docs/KEYBINDINGS.md](docs/KEYBINDINGS.md) for the complete reference.

## Validation

Repository checks do not install plugins or modify editor configuration:

```sh
./tests/run.sh
```

If Neovim is installed, the test also runs an offline headless startup check.

## Project status

ViewForge is at its initial bootstrap stage. The first installation should be
treated as a review build until it has passed the interactive acceptance list
in [docs/TESTING.md](docs/TESTING.md).

## License

No license has been selected yet. Until one is added, normal copyright rules
apply. Selecting an open-source license is an explicit project-owner decision.

