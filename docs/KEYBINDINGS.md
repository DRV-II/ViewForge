# Keybindings

The leader key is `Space`. Terminal applications do not transmit every
VS Code key combination consistently, so each important action has a leader
mapping.

## General

| Action | Key |
|---|---|
| Save current file | `Ctrl-S` |
| Clear search highlight | `Escape` |
| Move to left/down/up/right split | `Ctrl-H/J/K/L` |
| Resize split | `Ctrl-Up/Down/Left/Right` |
| Previous/next buffer | `Shift-H` / `Shift-L` |
| Close current buffer | `<Space>bd` |
| Show key hints | `<Space>` then pause |

## Search and navigation

| Action | Key |
|---|---|
| Find files | `Ctrl-P`, `<Space>ff` |
| Search text | `<Space>fg` |
| Open buffers | `<Space>fb` |
| Recent files | `<Space>fr` |
| Commands | `<Space>fc` |
| Help tags | `<Space>fh` |
| Diagnostics | `<Space>fd` |
| Toggle explorer | `Ctrl-B`, `<Space>e` |
| Reveal current file | `<Space>o` |

## Language intelligence

| Action | Key |
|---|---|
| Definition | `F12`, `gd` |
| Declaration | `gD` |
| Implementation | `gi` |
| References | `Shift-F12`, `gr` |
| Hover documentation | `K` |
| Signature help | `Ctrl-K` in insert mode |
| Rename | `F2`, `<Space>rn` |
| Code action | `<Space>ca` |
| Format manually | `<Space>cf` |
| Next/previous diagnostic | `]d` / `[d` |
| Diagnostic detail | `<Space>cd` |
| Problems panel | `<Space>xx` |

Manual formatting is intentionally explicit. It can change source text and
must be reviewed like any other code modification.

## Terminal

| Action | Key |
|---|---|
| Toggle terminal | `Ctrl-\`, `<Space>tt` |
| Leave terminal input mode | `Escape Escape` |
| Terminal split navigation | `Ctrl-H/J/K/L` |

## Git

These actions apply only to valid Git worktrees.

| Action | Key |
|---|---|
| Preview hunk | `<Space>gp` |
| Next/previous hunk | `]c` / `[c` |
| Toggle line blame | `<Space>gb` |

