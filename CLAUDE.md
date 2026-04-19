# CLAUDE.md

Guidance for AI agents working in this repo.

## What this is

A personal fish shell config, ported 1:1 from the owner's prior zsh
setup at `~/.config/zsh/.zshrc` and `~/.config/zsh/ianzsh/`. Intent is
*parity* with that zsh config, not a greenfield fish config.

## Conventions

- **Single-file `config.fish`** — mirrors the single-file `.zshrc` it
  replaces. Don't split into `conf.d/*.fish` unless there's a real
  reason (e.g. a tool like broot writing its own snippet).
- **Guard every tool init** with `type -q <tool>` or `test -d/-f` so
  the config stays portable across machines where not every tool is
  installed.
- **Use `fish_add_path -g`** (global scope) for PATH, not `set -gx
  PATH`. It's idempotent and doesn't leak into universal vars.
- **Use fish built-ins** (`string`, `path`, `test`) over external
  commands (`sed`, `dirname`, `realpath`) when equivalent.

## Gotchas that already bit us

- **Self-referential symlinks** — `status dirname` returns a relative
  path when the script is invoked as `fish install.fish`. Symlinks
  created with a relative target are resolved relative to the
  *symlink's own location*, not cwd. Always resolve with `path
  resolve` before symlinking. (Fixed in `9e2eb65`.)
- **broot writes into `config.fish`** — because `config.fish` is a
  symlink into this repo, `broot --install` edits the tracked file.
  Expect diffs after running install. Moving the source line into a
  non-symlinked `conf.d/broot.fish` would avoid this but adds
  complexity.
- **mise supersedes asdf** — both are loaded if both are installed
  (matches the source zsh config). Don't "fix" this by making them
  mutually exclusive; it's intentional behavior inherited from the
  prior setup.

## Things intentionally omitted

- `fubectl.source` (referenced in the old zsh config but never existed
  on disk).
- The `br` function — `broot --install` generates it; don't commit a
  copy.
- `zsh-autosuggestions`, `zsh-syntax-highlighting`, `fzf-tab` — fish
  has equivalents built in (autosuggestions, highlighting) or via
  `fzf.fish` (the `fzf-tab` equivalent).

## Before committing

- Run `fish -n <file>` on every changed `.fish` file.
- Don't add features beyond what exists in the original zsh config
  without asking.
- Don't introduce a new plugin manager or restructure layout without
  asking.
