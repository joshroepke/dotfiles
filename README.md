# dotfiles

macOS setup managed with [GNU Stow](https://www.gnu.org/software/stow/) and Homebrew.

## New machine

```bash
xcode-select --install   # wait for the installer to finish
git clone https://github.com/joshroepke/dotfiles.git ~/dotfiles
~/dotfiles/bootstrap.sh
```

Then create your local git identity (not tracked in this repo):

```bash
cat > ~/.gitconfig.local <<'EOF'
[user]
    name = Josh Roepke
    email = 18141726+joshroepke@users.noreply.github.com
EOF
```

Open a new terminal (or run `exec zsh`) when it finishes. Log out and back in once so the key-repeat setting takes effect.

## What bootstrap does

1. Checks for the Xcode Command Line Tools
2. Installs Homebrew and everything in the `Brewfile`
3. Sets up the Rust toolchain
4. Clones my Neovim config (`kickstart.nvim`) into `~/.config/nvim`
5. Installs Oh My Zsh and its plugins
6. Backs up conflicting files (to `*.bak`) and symlinks the packages with Stow
7. Applies a few macOS defaults

It's safe to re-run.

## Layout

Each top-level folder is a Stow package that mirrors `$HOME`.

| Package | Contents |
|---|---|
| `zsh` | `.zshrc` |
| `git` | `.gitconfig` |
| `ghostty` | Ghostty config |
| `claude` | Claude Code settings |

To link a package by hand: `stow --target="$HOME" <package>`

## Local, untracked files

- `~/.gitconfig.local`: git name and email
- `~/.zshrc.local`: machine-specific shell settings and secrets

Never commit credentials, tokens, `~/.aws/credentials`, or `~/.kube/config`.

## After setup

- `aws configure sso` (or `aws configure`)
- Add SSH keys to GitHub if you want to push over SSH
- Open `nvim` once and let the plugins and parsers install
- Configure Opencode

### Configure Opencode

Download of models takes time. Move out to manual step.

```bash
ollama serve &
ollama pull qwen2.5-coder:7b
cat > /tmp/Modelfile <<'EOF'
FROM qwen2.5-coder:7b
PARAMETER num_ctx 16384
EOF
ollama create quen2.5-coder-16k -f /tmp/Modelfile

```

