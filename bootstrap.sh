#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

# --- Xcode Command Line Tools ---
if ! xcode-select -p >/dev/null 2>&1; then
  xcode-select --install
  echo "Finish installing Command Line Tools, then re-run bootstrap."
  exit 1
fi

# --- Homebrew ---
if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"   # Apple Silicon
else
  eval "$(/usr/local/bin/brew shellenv)"      # Intel
fi

brew bundle --file="$REPO_DIR/Brewfile"


# --- Rust toolchain ---
export PATH="$(brew --prefix rustup)/bin:$PATH"
if ! rustup show active-toolchain >/dev/null 2>&1; then
  rustup default stable
fi

# --- Neovim config (HTTPS so it works before SSH keys exist) ---
if [ ! -d "$HOME/.config/nvim" ]; then
  git clone https://github.com/joshroepke/kickstart.nvim.git "$HOME/.config/nvim"
fi

# --- Oh My Zsh (KEEP_ZSHRC: .zshrc is managed by stow) ---
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# --- Third-party Oh My Zsh plugins ---
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom/}"
for repo in zsh-users/zsh-autosuggestions zsh-users/zsh-syntax-highlighting; do
  dest="$ZSH_CUSTOM/plugins/$(basename "$repo")"
  [ -d "$dest" ] || git clone "https://github.com/$repo" "$dest"
done


# --- Back up real files that would block stow ---
for f in .zshrc .gitconfig; do
  if [ -e "$HOME/$f" ] && [ ! -L "$HOME/$f" ]; then
    echo "Backing up ~/$f to ~/$f.bak"
    mv "$HOME/$f" "$HOME/$f.bak"
  fi
done

# --- Symlink dotfiles (skips packages that don't exist yet) ---
cd "$REPO_DIR"
packages=()
for p in ghostty zsh git claude opencode; do
  if [ -d "$p" ]; then
    packages+=("$p")
  else
    echo "Skipping stow package '$p' (not found)"
  fi
done
stow --target="$HOME" "${packages[@]}"

# --- Workspace for other repos ---
mkdir -p "$HOME/repos"

# --- macOS defaults ---
defaults write com.apple.dock autohide -bool true
defaults write NSGlobalDomain KeyRepeat -int 2
killall Dock || true

echo "Done. Open a new terminal (or run: exec zsh)."
