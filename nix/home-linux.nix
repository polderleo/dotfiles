# Home Manager settings for Linux user accounts. Imported next to `home.nix` in `flake.nix`.
{ pkgs, ... }:

{
  home.username = "ldsr";
  home.homeDirectory = "/home/ldsr";

  home.packages = [
    # Lets programs on the server handle `TERM=xterm-ghostty` from SSH sessions.
    pkgs.ghostty.terminfo
  ];
}
