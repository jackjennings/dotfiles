#!/bin/sh

set -eu

if ! type "brew" > /dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# Put brew and its installed tools on PATH for this shell and the chezmoi
# scripts it spawns (a fresh install doesn't do this, and .zprofile isn't
# sourced until the next login shell).
eval "$(/opt/homebrew/bin/brew shellenv)"

brew install chezmoi gh

if [ ! -f ~/.ssh/id_rsa ]; then
  ssh-keygen -f ~/.ssh/id_rsa
fi

gh auth login \
  --git-protocol ssh \
  --hostname github.com

# DOTFILES_REPO can point at a local checkout to test unpushed changes.
chezmoi init --apply "${DOTFILES_REPO:-https://github.com/jackjennings/dotfiles.git}"
