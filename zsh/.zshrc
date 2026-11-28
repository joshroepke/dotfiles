# Homebrew
eval "$(/opt/homebrew/bin/brew shellenv)"

# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="candy"
plugins=(git kubectl aws sudo extract zsh-autosuggestions zsh-syntax-highlighting)
source "$ZSH/oh-my-zsh.sh"

# fzf (Ctrl-R, Ctrl-T, Alt-C) and zoxide (z)
source <(fzf --zsh)
eval "$(zoxide init zsh)"


# Aliases
alias kx=kubectx
alias kn=kubens

# Rust (rustup is keg-only in Homebrew)
export PATH="$(brew --prefix rustup)/bin:$PATH"

# Machine-specific settings (not tracked)
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
