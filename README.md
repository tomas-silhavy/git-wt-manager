# wtm — Git Worktree Manager TUI

A self-contained, zero-dependency terminal UI for managing Git worktrees (`.anchor`-based project layout), with remote-deleted branch (`GONE`) detection, multi-select batch actions, an interactive branch detail page, open PR status via `gh`, and a GitKraken-style vertical-lane commit graph.

## Requirements

- **Linux / macOS / WSL**
- **Python 3.9+** (standard library `curses` only — no `pip install` required)
- **Git 2.25+**
- **Optional:** [GitHub CLI (`gh`)](https://cli.github.com/) authenticated (`gh auth login`) for live open PR status on the detail page

## Quick Install (One-Liner)

```bash
curl -fsSL https://raw.githubusercontent.com/tomas-silhavy/git-wt-manager/main/install.sh | bash
```

To install into a custom directory (default is `~/.local/bin`):

```bash
curl -fsSL https://raw.githubusercontent.com/tomas-silhavy/git-wt-manager/main/install.sh | WTM_INSTALL_DIR=/usr/local/bin bash
```

### Manual Install

```bash
mkdir -p ~/.local/bin
curl -fsSL https://raw.githubusercontent.com/tomas-silhavy/git-wt-manager/main/wtm -o ~/.local/bin/wtm
chmod +x ~/.local/bin/wtm
```

Make sure `~/.local/bin` is on your `PATH` (add to `~/.bashrc` or `~/.zshrc` if needed):

```bash
export PATH="$HOME/.local/bin:$PATH"
```

### Update / Uninstall

- **Update:** re-run the quick install one-liner above.
- **Uninstall:** `rm -f ~/.local/bin/wtm`

## Usage

### Initialize a new worktree project

Create an empty folder and run `wtm` inside it:

```bash
mkdir my-project && cd my-project
wtm
```

`wtm` prompts for the repository URL and initial branch, clones `--no-checkout` into `.anchor/`, creates `.base/`, checks out the initial worktree, and opens the manager.

### Manage an existing worktree project

Run `wtm` from the project root (or any worktree inside it):

```bash
cd ~/work/my-project
wtm             # opens immediately and runs git fetch --all --prune in the background
wtm --no-fetch  # skip background fetch on startup
```

### Project `.base/` template files (optional)

Put local IDE/config files (such as `.idea/`, `.env`, or symlinks) inside `<project-root>/.base/`.
- When adding a worktree, `wtm` copies everything from `.base/` into the new worktree (preserving symlinks and merging directories).
- When removing a worktree, `wtm` removes those copied `.base/` entries first so Git can remove the worktree cleanly.

## Keybindings

Press **`F1`** or **`?`** inside `wtm` at any time for the full scrollable command reference (including the exact underlying `git` / `gh` commands).

### Main List

| Key | Action |
|---|---|
| `↑` / `↓` or `j` / `k` | Move cursor (`PgUp`/`PgDn` scroll) |
| `Space` / `Ctrl+A` | Toggle multi-select / select all (for Pull, Merge, Remove, Force-Rm) |
| `Enter` | Open Worktree Detail page |
| `/` | Live filter |
| `F1` / `?` | Help & underlying command reference |
| `F2` / `a` | Add worktree (with `Tab` branch autocomplete) |
| `F3` / `p` | `git pull` (current or multi-selected) |
| `F4` / `m` | Merge from default branch (`origin/master` or `origin/main`) |
| `F5` / `f` / `r` | Fetch & prune remotes (`git fetch --all --prune --prune-tags`) |
| `F6` / `t` | Open Git Tree Graph |
| `F7` / `C` | Commit changes (with optional `git add -A` toggle) |
| `F8` / `x` | Remove worktree(s) + optional local/remote branch cleanup |
| `F9` / `X` | Force remove worktree(s) (`--force`) |
| `F10` / `c` | Batch clean `GONE` (remote-deleted) worktrees |
| `F11` / `s` | Open interactive shell (`$SHELL`) in worktree |
| `l` / `u` / `P` | Link `current` symlink / Set upstream / Prune stale worktree metadata |
| `Esc` / `F12` / `q` | Clear filter/selection, or quit |

### Worktree Detail Page (`Enter`)

- Shows branch metadata, live `git ls-remote` check, open PR status (`o` to view PR details & URL), changed files, and recent commits.
- **Changed files:** `Space` stage/unstage · `Enter` colorized diff · `d` / `Delete` revert/reset file (with confirmation).
- **`F2` / `t`:** Open the Git Tree Graph page.
- **`Esc` / `F12`:** Return to the Main List.

### Git Tree Graph Page (`F2` / `t` or `F6` from Main List)

- Continuous colored vertical lanes with 90° rounded bends (`●` commit, `◆` merge) and colored branch/tag pills.
- `↑` / `↓` or `j` / `k` navigate commits · `Enter` / `F2` full colorized commit diff · `a` / `F3` cycle scope (`Branch + Default` → `Branch` → `All Branches`) · `+` / `F4` load +250 more commits · `/` search commits · `Esc` / `F12` go back.
