#!/usr/bin/env bash
set -euo pipefail

REPO_RAW="https://raw.githubusercontent.com/tomas-silhavy/git-wt-manager/main"
INSTALL_DIR="${WTM_INSTALL_DIR:-$HOME/.local/bin}"
TARGET="$INSTALL_DIR/wtm"

echo "Installing wtm (Git Worktree Manager)..."

if ! command -v python3 >/dev/null 2>&1; then
    echo "Error: python3 (3.9+) is required but not found." >&2
    exit 1
fi

if ! command -v git >/dev/null 2>&1; then
    echo "Error: git is required but not found." >&2
    exit 1
fi

if ! python3 -c "import sys; raise SystemExit(0 if sys.version_info >= (3, 9) else 1)"; then
    echo "Error: Python 3.9+ is required (found $(python3 --version))." >&2
    exit 1
fi

mkdir -p "$INSTALL_DIR"

if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$REPO_RAW/wtm" -o "$TARGET"
elif command -v wget >/dev/null 2>&1; then
    wget -qO "$TARGET" "$REPO_RAW/wtm"
else
    echo "Error: curl or wget is required to download wtm." >&2
    exit 1
fi

chmod 0755 "$TARGET"
echo "Installed wtm to $TARGET"

case ":$PATH:" in
    *":$INSTALL_DIR:"*)
        echo "Ready! Run 'wtm --help' or 'wtm' inside a worktree project folder."
        ;;
    *)
        echo ""
        echo "Note: $INSTALL_DIR is not in your PATH."
        echo "Add this line to your ~/.bashrc or ~/.zshrc and restart your shell:"
        echo "  export PATH=\"$INSTALL_DIR:\$PATH\""
        ;;
esac
