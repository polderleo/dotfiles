#!/bin/sh
# Frees disk space on the Mac: `./cleanup.sh`. Asks for sudo because the nix-darwin generations belong to root.
set -eu

brew cleanup --prune=all

# My own profile lives in ~/.local/state, where the root run below doesn't look.
nix-env --delete-generations 30d
sudo nix-collect-garbage --delete-older-than 30d
