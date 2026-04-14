#!/usr/bin/env bash
# install.sh — symlink dotfiles into ~/.config/
# Safe to re-run: backs up existing non-symlink files before replacing.
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

# Each entry: <source-file-or-dir> <symlink-target>
links=(
  "$DOTFILES/kitty"          "$HOME/.config/kitty"
  "$DOTFILES/nvim"           "$HOME/.config/nvim"
  "$DOTFILES/tmux"           "$HOME/.config/tmux"
  "$DOTFILES/git/gitconfig"  "$HOME/.gitconfig"
)

for ((i=0; i<${#links[@]}; i+=2)); do
  src="${links[i]}"
  dst="${links[i+1]}"

  if [ -L "$dst" ]; then
    # Already a symlink — remove and re-create (in case repo moved)
    rm "$dst"
  elif [ -e "$dst" ]; then
    # Existing real file/dir — back it up
    backup="${dst}.bak.$(date +%Y%m%d%H%M%S)"
    echo "Backing up $dst -> $backup"
    mv "$dst" "$backup"
  fi

  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  echo "Linked $dst -> $src"
done

# Clean up old ~/.tmux.conf if it exists (now lives in ~/.config/tmux/)
if [ -e "$HOME/.tmux.conf" ] || [ -L "$HOME/.tmux.conf" ]; then
  echo "Removing old ~/.tmux.conf (now at ~/.config/tmux/tmux.conf)"
  rm "$HOME/.tmux.conf"
fi

# ── Bash config: source bashrc_extra from ~/.bashrc ──────────
SOURCE_LINE="source \"$DOTFILES/bash/bashrc_extra\""
if ! grep -qF "bash/bashrc_extra" "$HOME/.bashrc" 2>/dev/null; then
  echo "" >> "$HOME/.bashrc"
  echo "# Dotfiles customizations" >> "$HOME/.bashrc"
  echo "$SOURCE_LINE" >> "$HOME/.bashrc"
  echo "Added source line to ~/.bashrc"
else
  echo "~/.bashrc already sources bashrc_extra — skipping"
fi

# ── Dependency check ─────────────────────────────────────────
echo ""
if ! command -v fzf &>/dev/null; then
  echo "NOTE: fzf not found. Install for fuzzy Ctrl+R history search:"
  echo "  sudo apt install fzf"
fi

echo ""
echo "Done. Restart kitty/tmux or open a new shell to pick up changes:"
echo "  tmux: Ctrl-a r"
echo "  kitty: Ctrl+Shift+F5"
echo "  nvim: :Lazy sync"
echo "  bash: source ~/.bashrc (or open new terminal)"
