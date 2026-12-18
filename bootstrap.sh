#!/usr/bin/env bash
# Sets up a new Mac from this repo. Safe to run more than once.
# Usage: ./bootstrap.sh [--macos | --no-macos]
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APPLY_MACOS=ask
case "${1:-}" in
  --macos) APPLY_MACOS=yes ;;
  --no-macos) APPLY_MACOS=no ;;
  "") ;;
  *) echo "usage: $0 [--macos | --no-macos]" >&2; exit 1 ;;
esac

step() { printf '\n\033[1;34m==> %s\033[0m\n' "$*"; }

step "Xcode Command Line Tools"
if xcode-select -p >/dev/null 2>&1; then
  echo "already installed"
else
  xcode-select --install || true
  echo "Finish the installer dialog; waiting for it to complete..."
  until xcode-select -p >/dev/null 2>&1; do sleep 5; done
fi

step "Homebrew"
if [ -x /opt/homebrew/bin/brew ]; then
  BREW=/opt/homebrew/bin/brew
elif [ -x /usr/local/bin/brew ]; then
  BREW=/usr/local/bin/brew
else
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  if [ -x /opt/homebrew/bin/brew ]; then BREW=/opt/homebrew/bin/brew; else BREW=/usr/local/bin/brew; fi
fi
# zsh/zprofile makes this permanent once dotbot links it.
eval "$("$BREW" shellenv)"
brew --version | head -1

step "brew bundle"
# mas entries fail until you sign in to the App Store; the rest still installs.
brew bundle --file="$DOTFILES/Brewfile" || echo "warning: some Brewfile entries failed; rerun ./bootstrap.sh after fixing them"

step "oh-my-zsh"
ZSH_DIR="$HOME/.oh-my-zsh"
ZSH_CUSTOM_DIR="$ZSH_DIR/custom"
[ -d "$ZSH_DIR" ] || git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git "$ZSH_DIR"
[ -d "$ZSH_CUSTOM_DIR/themes/spaceship-prompt" ] || git clone --depth 1 https://github.com/spaceship-prompt/spaceship-prompt.git "$ZSH_CUSTOM_DIR/themes/spaceship-prompt"
ln -sfn "$ZSH_CUSTOM_DIR/themes/spaceship-prompt/spaceship.zsh-theme" "$ZSH_CUSTOM_DIR/themes/spaceship.zsh-theme"
[ -d "$ZSH_CUSTOM_DIR/plugins/zsh-autosuggestions" ] || git clone --depth 1 https://github.com/zsh-users/zsh-autosuggestions.git "$ZSH_CUSTOM_DIR/plugins/zsh-autosuggestions"

step "Move aside files that dotbot would link over"
# Dotbot does not replace a real file with a link, so move each one to <name>.pre-dotfiles.
sed -n 's/^    \(~[^:]*\):.*/\1/p' "$DOTFILES/install.conf.yaml" | while IFS= read -r target; do
  path="$HOME${target#\~}"
  if [ -e "$path" ] && [ ! -L "$path" ]; then
    backup="$path.pre-dotfiles"
    [ -e "$backup" ] && backup="$backup.$(date +%Y%m%d%H%M%S)"
    mv "$path" "$backup"
    echo "moved $path -> $backup"
  fi
done

step "dotbot"
"$DOTFILES/install"

step "macOS settings"
if [ "$APPLY_MACOS" = ask ]; then
  if [ -t 0 ]; then
    read -r -p "Apply macOS settings from macos.sh? [y/N] " reply
    [[ "$reply" =~ ^[Yy]$ ]] && APPLY_MACOS=yes || APPLY_MACOS=no
  else
    APPLY_MACOS=no
  fi
fi
if [ "$APPLY_MACOS" = yes ]; then "$DOTFILES/macos.sh"; else echo "skipped (run ./macos.sh later)"; fi

step "Done"
[ -f "$HOME/.secrets" ] || echo "Create ~/.secrets (chmod 600) with your tokens; see SETUP.md."
echo "Open a new terminal to load the shell config."
