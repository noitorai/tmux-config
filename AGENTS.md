# Repository Guidelines

## Project Structure & Module Organization
- Root: `tmux.conf` — main tmux configuration loaded by your sessions.
- `plugins/` — vendored third‑party plugins:
  - `tpm/` (tmux plugin manager)
  - `tmux-sensible/` (sane defaults)
  - `tmux-mem-cpu-load/` (CPU/memory/load status segment)
- Plugins are resolved via `TMUX_PLUGIN_MANAGER_PATH=$HOME/.config/tmux/plugins` as set in `tmux.conf`.

## Build, Test, and Development Commands
- Reload config: `tmux source-file ~/.config/tmux/tmux.conf` — apply changes without restarting tmux.
- Install plugins: inside tmux press `prefix` + `I`, or run `~/.config/tmux/plugins/tpm/bin/install_plugins`.
- Update/clean plugins: `~/.config/tmux/plugins/tpm/bin/update_plugins` / `~/.config/tmux/plugins/tpm/bin/clean_plugins` (or `prefix` + `U` to update).
- Smoke test in isolated server: `tmux -L test -f ~/.config/tmux/tmux.conf new -d && tmux -L test kill-server` — validates syntax/load.

## Coding Style & Naming Conventions
- Indent continued commands and `if-shell` blocks by 2 spaces.
- Group related settings under clear headers (e.g., `### Basic`, `### Plugin configuration`).
- Use lowercase option names and prefer global flags (`-g`) for defaults.
- Bindings: use explicit key tables (e.g., `-T copy-mode-vi`) and add short, descriptive comments.

## Testing Guidelines
- After edits, run the smoke test above; check for errors in stderr.
- Verify status line renders as intended; Nerd Fonts improve powerline glyphs.
- Clipboard: this repo uses `xsel` for copy on Linux—confirm it’s installed or adjust per OS.

## Commit & Pull Request Guidelines
- Commit format: `type(scope): summary`.
  - Examples: `feat(status): add CPU/mem segment`, `refactor(keys): use vi copy-mode`.
- PRs should include:
  - Concise description and rationale.
  - Screenshots/GIFs if status line/UI changed.
  - Repro steps (commands to reload/test) and expected results.
  - Linked issues, if any.

## Security & Configuration Tips
- Current prefix is `C-z`; confirm it doesn’t conflict with your shell/editor.
- Avoid committing machine‑specific secrets or hostnames.
- If you need local overrides, keep them untracked (e.g., a separate include) to prevent accidental commits.

