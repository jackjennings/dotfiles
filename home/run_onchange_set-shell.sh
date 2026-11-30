#!/bin/sh

# zsh now comes from the nix flake. /run/current-system/sw/bin/zsh is a stable
# symlink into the active generation, and nix-darwin's environment.shells adds
# it to /etc/shells — dscl accepts a path that is not listed, but login then
# falls back, so the check is worth making.
SHELL_PATH=/run/current-system/sw/bin/zsh

if [ ! -x "$SHELL_PATH" ]; then
  echo "$SHELL_PATH missing; run the nix-darwin switch first." >&2
  exit 0
fi

if ! grep -qxF "$SHELL_PATH" /etc/shells; then
  echo "$SHELL_PATH not in /etc/shells; check environment.shells in nix/modules/system.nix." >&2
  exit 0
fi

echo "Setting shell to $SHELL_PATH"
sudo dscl . -create /Users/$USER UserShell $SHELL_PATH
