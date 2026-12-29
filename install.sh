#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"
brew bundle install --no-upgrade

stow --no-folding -t "$HOME" \
  zsh starship nvim tmux workmux
