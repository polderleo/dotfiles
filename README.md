# Leopolds dotfiles

My Mac runs on [nix-darwin](https://github.com/nix-darwin/nix-darwin) with [Home Manager](https://github.com/nix-community/home-manager). On Linux machines where I only get a user account, Home Manager runs standalone with the same shell setup.

## Mac setup

- [Install Nix](https://github.com/DeterminateSystems/nix-installer)
- Clone this repo to `~/dotfiles`
- Put the age key for the secrets at `~/.config/sops/age/keys.txt`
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

`./cleanup.sh` prunes Homebrew and deletes Nix generations older than 30 days.

## SSH Setup

Generate new keyfile: `ssh-keygen -t ed25519`  
Change password: `ssh-keygen -p -f ~/.ssh/id_ed25519`  
Add password to keychain: `ssh-add --apple-use-keychain ~/.ssh/id_ed25519`
