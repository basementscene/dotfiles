#!/usr/bin/env bash
# Sets up a fresh Mac from github.com/basementscene/dotfiles.
# Safe to re-run: every step skips what's already done.
set -euo pipefail
REPO="basementscene/dotfiles"

# 1. Xcode Command Line Tools (provides git)
if ! xcode-select -p >/dev/null 2>&1; then
  xcode-select --install
  echo "Finish the Command Line Tools install, then re-run this script."
  exit 1
fi

# 2. Homebrew
if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

# 3. Download this repo
brew install chezmoi
chezmoi init "$REPO"

# 4. Apps and tools from the Brewfile
brew bundle --file="$(chezmoi source-path)/Brewfile"

# 5. oh-my-zsh and custom plugins
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
clone() { [ -d "$ZSH_CUSTOM/plugins/$2" ] || git clone --depth 1 "https://github.com/$1" "$ZSH_CUSTOM/plugins/$2"; }
clone zsh-users/zsh-autosuggestions zsh-autosuggestions
clone zsh-users/zsh-syntax-highlighting zsh-syntax-highlighting
clone joshskidmore/zsh-fzf-history-search zsh-fzf-history-search

# 6. Put dotfiles in place (.zshrc etc.)
chezmoi apply
echo "Done. Open a new terminal window."
