# Niks dotfiles

This is my personal dotfiles repository. It is managed with [Nix](https://nixos.org/) and [Nix-darwin](https://github.com/LnL7/nix-darwin). I use these dotfiles on macOS and on NixOS. But this guide is only for macOS.

## Setup

- [Install Nix](https://github.com/DeterminateSystems/nix-installer)
- Clone this repo to `~/dotfiles`
- Run `nix run nix-darwin -- switch --flake ~/dotfiles`
- Import uBlock setting via the import features in browser

## Linux user account

On Linux machines where I only get a user account, Home Manager runs standalone with the same config as the Mac, minus `nix/home-darwin.nix`. The user has to be called `ldsr`, otherwise change `home.username` in `flake.nix`.

- Give the machine SSH access to GitHub, with a key of its own or with `ssh -A`
- `nix-shell -p git --run "git clone git@github.com:polderleo/dotfiles.git ~/dotfiles"`
- `nix --extra-experimental-features "nix-command flakes" run home-manager -- switch --flake ~/dotfiles`, afterwards `nix-switch` is enough
- fish becomes the login shell when the admin sets `users.users.ldsr.shell = pkgs.fish` and `programs.fish.enable = true`

## System software update

`softwareupdate -ia`

## System cleanup

`./cleanup.sh`

## SSH Setup

Generate new keyfile: `ssh-keygen -t ed25519 -C "niklasravnsborg@gmail.com"`  
Change password: `ssh-keygen -p -f ~/.ssh/id_ed25519`  
Add password to keychain: `ssh-add --apple-use-keychain ~/.ssh/id_ed25519`

## Connect with public network

- Deactivate NextDNS: `nextdns deactivate`
- Connect to network
- Clear DNS cache: `sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder`
- Reactivate NextDNS: `nextdns activate`
