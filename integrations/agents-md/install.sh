#!/usr/bin/env bash
# install.sh — installer for the ilta-teachers `teacher` CLI
#
# Usage:
#   curl -sL https://raw.githubusercontent.com/<USER>/ilta-teachers/main/integrations/agents-md/install.sh | bash
#
# What it does:
#   1. Clones or updates the ilta-teachers repo at ~/.ilta-teachers
#   2. Symlinks ~/.local/bin/teacher to the CLI
#   3. Prints shell-init instructions if ~/.local/bin is not on PATH

set -euo pipefail

REPO_URL="${ILTA_TEACHERS_REPO_URL:-https://github.com/<YOUR-GITHUB-USERNAME>/ilta-teachers.git}"
INSTALL_DIR="$HOME/.ilta-teachers"
BIN_DIR="$HOME/.local/bin"
LINK="$BIN_DIR/teacher"

echo "[install] target repo:    $REPO_URL"
echo "[install] install dir:    $INSTALL_DIR"
echo "[install] symlink target: $LINK"

if ! command -v git >/dev/null 2>&1; then
  echo "error: git is required" >&2
  exit 1
fi

if [ -d "$INSTALL_DIR/.git" ]; then
  echo "[install] repo already present — pulling latest"
  git -C "$INSTALL_DIR" pull --ff-only
else
  git clone --depth 1 "$REPO_URL" "$INSTALL_DIR"
fi

mkdir -p "$BIN_DIR"
ln -sf "$INSTALL_DIR/integrations/agents-md/bin/teacher" "$LINK"
chmod +x "$INSTALL_DIR/integrations/agents-md/bin/teacher"

echo ""
echo "[install] done."

if ! echo ":$PATH:" | grep -q ":$BIN_DIR:"; then
  echo ""
  echo "[install] NOTE: $BIN_DIR is not on your PATH."
  echo "Add this to your shell init file (~/.bashrc, ~/.zshrc, ~/.profile):"
  echo ""
  echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
  echo ""
  echo "Then reload: source ~/.zshrc  (or restart your shell)"
fi

echo ""
echo "Try it:"
echo "  teacher list"
echo "  teacher kim-younghan"
