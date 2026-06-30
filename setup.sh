#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

case "$(uname -s)" in
  Darwin*)              OS="mac" ;;
  Linux*)               OS="linux" ;;
  MINGW*|MSYS*|CYGWIN*) OS="windows" ;;
  *)                    OS="linux" ;;
esac

echo "OS       : $OS"
echo "Dotfiles : $DOTFILES_DIR"
echo ""

# Append a line to a file if not already present
append_if_missing() {
  local file="$1"
  local line="$2"
  touch "$file"
  if grep -qF "$line" "$file" 2>/dev/null; then
    echo "  skip (already set): $file"
  else
    echo "$line" >> "$file"
    echo "  updated: $file"
  fi
}

# Create a symlink (backs up any existing file that isn't already the right symlink)
make_symlink() {
  local src="$1"
  local dst="$2"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "  skip (already linked): $dst"
    return
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mv "$dst" "${dst}.bak"
    echo "  backed up: ${dst}.bak"
  fi
  if ln -s "$src" "$dst" 2>/dev/null; then
    echo "  linked: $dst -> $src"
  elif [ -d "$src" ]; then
    echo "  warning: symlink failed for directory, skipping: $dst"
    echo "    (enable Windows Developer Mode or run as admin to allow symlinks)"
  else
    cp "$src" "$dst"
    echo "  copied: $src -> $dst  (symlink unavailable)"
  fi
}

echo "=== Shell (bash) ==="
append_if_missing "$HOME/.bash_profile" "[ -f \"$DOTFILES_DIR/.bash_profile\" ] && . \"$DOTFILES_DIR/.bash_profile\""
append_if_missing "$HOME/.bashrc"       "[ -f \"$DOTFILES_DIR/.bashrc\" ] && . \"$DOTFILES_DIR/.bashrc\""

if [ "$OS" != "windows" ]; then
  echo ""
  echo "=== Shell (zsh) ==="
  append_if_missing "$HOME/.zprofile" "[ -f \"$DOTFILES_DIR/.zprofile\" ] && . \"$DOTFILES_DIR/.zprofile\""
  append_if_missing "$HOME/.zshrc"    "[ -f \"$DOTFILES_DIR/.zshrc\" ] && . \"$DOTFILES_DIR/.zshrc\""
fi

echo ""
echo "=== Git ==="
if git config --global --get-all include.path 2>/dev/null | grep -qF "$DOTFILES_DIR/.gitconfig.alias"; then
  echo "  skip (already included): .gitconfig.alias"
else
  git config --global --add include.path "$DOTFILES_DIR/.gitconfig.alias"
  echo "  added include.path -> .gitconfig.alias in ~/.gitconfig"
fi

echo ""
echo "=== Scripts ==="
make_symlink "$DOTFILES_DIR/scripts" "$HOME/.bash_script"

if [ "$OS" = "windows" ]; then
  echo ""
  echo "=== Windows terminal ==="
  make_symlink "$DOTFILES_DIR/.minttyrc" "$HOME/.minttyrc"
fi

echo ""
echo "Done! Restart your terminal to apply changes."
