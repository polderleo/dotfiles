# Home Manager settings that only make sense on the Mac. Imported next to `home.nix` in `flake.nix`.
{
  config,
  lib,
  pkgs,
  secretsPath,
  ...
}:

let
  homePath = config.home.homeDirectory;
  configDir = "${homePath}/dotfiles";
  wallpaper = "${configDir}/macos/wallpaper.png";
in
{
  programs.fish.shellAliases = {
    # Copy file to clipboard interactively
    fc = "find . -maxdepth 1 -type f -print0 | fzf --read0 --print0 --header \"Select file to copy\" | xargs -0 -I {} sh -c 'pbcopy < \"$1\"' _ {}";

    # open here
    o = "open .";

    # fast dotfile editing
    dot = "zed ~/dotfiles";
  };

  home.file.".finicky.ts".source =
    config.lib.file.mkOutOfStoreSymlink "${configDir}/finicky/.finicky.ts";

  sops = {
    age.keyFile = "${homePath}/.config/sops/age/keys.txt";
    age.sshKeyPaths = [ ];
    secrets.ssh-config = {
      sopsFile = "${secretsPath}/ssh-config";
      format = "binary";
      path = "${homePath}/.ssh/config";
      mode = "0600";
    };
  };

  services.ollama = {
    enable = true;
  };

  home.activation = {
    setWallpaper = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      /usr/bin/osascript -e 'tell application "Finder" to set desktop picture to POSIX file "${wallpaper}"'
    '';

    copyKeyboardLayout = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      target_dir="$HOME/Library/Keyboard Layouts"
      target_bundle="$target_dir/Roman.bundle"

      mkdir -p "$target_dir"

      if [ -e "$target_bundle" ]; then
        echo "Roman.bundle already exists at $target_bundle; skipping copy."
      else
        cp -R ${configDir}/macos/Roman.bundle "$target_dir/"
      fi
    '';

    # Finicky picks the browser for each link, see finicky/.finicky.ts.
    # defaultbrowser does nothing if Finicky is already the default, so macOS asks for confirmation only once.
    setDefaultBrowser = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      ${pkgs.defaultbrowser}/bin/defaultbrowser finicky
    '';

    # I would prefer to symlink this file, but macOS seems to ignore symlinks in LaunchAgents
    copyTimematorRestart = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      cp -R ${configDir}/macos/timemator.restart.plist ~/Library/LaunchAgents/
    '';
  };
}
