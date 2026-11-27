# Home Manager settings for Linux user accounts. Imported next to `home.nix` in `flake.nix`.
{ pkgs, llmAgents, ... }:

{
  home.username = "ldsr";
  home.homeDirectory = "/home/ldsr";

  home.packages = [
    # Lets programs on the server handle `TERM=xterm-ghostty` from SSH sessions.
    pkgs.ghostty.terminfo

    # T3 Code server, the `t3` command. Its wrapper puts claude, codex and other agent CLIs on its PATH.
    llmAgents.t3code
  ];
}
