#!/usr/bin/env bash

sed -n 1,15p bootstrap.sh

set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

eval "$(/opt/homebrew/bin/brew shellenv)"

brew bundle --file="$REPO_DIR/Brewfile"

export PATH="$(brew --prefix rustup)/bin:$PATH"
if ! rustup show active-toolchain > /dev/null 2>&1; then
  rustup default stable
fi

if ! command -v rustc >/dev/null 2>&1; then
  rustup default stable
fi

if [ ! -d "$HOME/.config/nvim" ]; then
  git clone git@github.com:joshroepke/kickstart.nvim.git "$HOME/.config/nvim"
fi

cd "$REPO_DIR"
stow --target="$HOME" ghostty zsh git claude

defaults write com.apple.dock automide -bool true
defaults write NSGlobalDomain KeyRepeat -int 2
killall Dock || true
 
