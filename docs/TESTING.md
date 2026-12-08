# Validation

## Repository checks

Run from the repository root:

```sh
./tests/run.sh
```

The checks validate shell syntax, required project files, and—when Neovim is
available—offline headless startup. They do not download plugins or alter user
configuration.

## Interactive acceptance

Use an expendable editing session and verify each item before changing editor
defaults:

1. Start `VIEWFORGE_OFFLINE=1 viewforge` and confirm built-in startup succeeds.
2. Start `viewforge`, allow plugin bootstrap, and run `:Lazy check`.
3. Run `:checkhealth viewforge`.
4. Open a C or C++ file and confirm syntax highlighting.
5. Use `Ctrl-P` to find a file.
6. Use `<Space>fg` to search project text with `ripgrep`.
7. Confirm `F12`, `gr`, hover, completion, and diagnostics through `clangd`.
8. Open and close the explorer without modifying source.
9. Open a terminal and confirm it inherits the expected working directory.
10. Load representative compiler output into the quickfix list separately.
11. In a Git repository, confirm Git signs attach.
12. Outside a Git repository, confirm Git signs do not attach.
13. Confirm create, rename, and delete operations request normal confirmation.
14. Start with `VIEWFORGE_SAFE_MODE=1` and confirm explorer mutations are blocked.
15. Set `VIEWFORGE_PROJECT_ROOT` and confirm `:ViewForgeContext` reports it.
16. Confirm `vim file.c` still uses the original classic Vim configuration.

Build success, test success, debugger behavior, and repository state are
separate evidence and are not implied by these checks.

