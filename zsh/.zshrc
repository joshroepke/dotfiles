# Homebrew
eval "$(/opt/homebrew/bin/brew shellenv)"

# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="candy"
plugins=(git)
source "$ZSH/oh-my-zsh.sh"

# Rust (rustup is keg-only in Homebrew)
export PATH="$(brew --prefix rustup)/bin:$PATH"

# Machine-specific settings (not tracked)
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
