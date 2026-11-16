# Essentially the same as `shell/.env.sh`, but for fish. Sourcing `shell/.env.sh`
# directly with something like `bass` or `plugin-foreign-env` worked, but it it
# added ~200ms to shell startup time, which is quite a lot.

# GUI apps (e.g. Zed) launched from launchd inherit `__ETC_PROFILE_NIX_SOURCED`
# but a PATH stripped of the Nix profile dirs. That guard makes `nix-daemon.fish`
# exit early without re-adding them, so `atuin`/`fnm`/`any-nix-shell` go missing.
# Re-assert the Nix paths here (idempotent; no-op in fully-inherited shells).
fish_add_path --prepend --global /nix/var/nix/profiles/default/bin
fish_add_path --prepend --global /run/current-system/sw/bin
fish_add_path --prepend --global $HOME/.nix-profile/bin

# Add Homebrew to PATH
# TODO: Remove this once we're using nix-homebrew again
set -a PATH /opt/homebrew/bin
set -a PATH /opt/homebrew/sbin

# Add bun bin
set -a PATH $HOME/.bun/bin

# Disable brew auto update
set -gx HOMEBREW_NO_AUTO_UPDATE true

# Set Helix editor
set -gx EDITOR hx

# Set Docker default platform - fixes issue with M1 Macs
set -gx DOCKER_DEFAULT_PLATFORM linux/amd64
