# Home Manager settings for Linux user accounts. Imported next to `home.nix` in `flake.nix`.
{
  pkgs,
  config,
  llmAgents,
  ...
}:

{
  home.username = "ldsr";
  home.homeDirectory = "/home/ldsr";

  home.packages = [
    # Lets programs on the server handle `TERM=xterm-ghostty` from SSH sessions.
    pkgs.ghostty.terminfo

    # T3 Code server, the `t3` command. Its wrapper puts claude, codex and other agent CLIs on its PATH.
    llmAgents.t3code
    # Antigravity CLI. T3 Code runs `agy agentapi` for its Antigravity provider, which also needs node on PATH.
    llmAgents.antigravity-cli
    pkgs.nodejs
  ];

  # Personal Rex server as a systemd user service. Lingering is on, so it keeps running while I'm logged out.
  services.rex.enable = true;

  # Home Manager writes ~/.ssh/config only with this on. Rex adds its guard there so ssh from a Rex terminal
  # sends xterm-256color to hosts without the xterm-rex terminfo.
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
  };

  # Override the shared GPG signing setup in git/.gitconfig with this machine's SSH signing key.
  home.file.".gitconfig.local".text = ''
    [gpg]
    	format = ssh
    [user]
    	signingkey = ${config.home.homeDirectory}/.ssh/id_ed25519_signing.pub
    [gpg "ssh"]
    	allowedSignersFile = ${config.home.homeDirectory}/.ssh/allowed_signers
  '';
}
