#!/bin/bash
set -e
DOTFILES="$(cd "$(dirname "$0")" && pwd)"

if ! git -C "$DOTFILES" diff --quiet || ! git -C "$DOTFILES" diff --cached --quiet; then
  echo "dotfiles-mac has uncommitted changes. Aborting."
  exit 1
fi

stow_pkg() {
  echo "Stowing $1..."
  stow -v --adopt -d "$DOTFILES" -t "$HOME" "$1"
  git -C "$DOTFILES" checkout -- .
}

stow_pkg aerospace
stow_pkg borders
stow_pkg ghostty
stow_pkg sketchybar

echo "Done."
