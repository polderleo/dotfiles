{
  pkgs,
  config,
  lib,
  secretsPath,
  ...
}:

let
  wallpaper = "${configDir}/macos/wallpaper.png";
  shellAliases = {
    # Set the `TERM` env var to fix color display with `delta` as long as lazygit doesn't support Ghostty.
    # Relevant Pull Request: https://github.com/jesseduffield/lazygit/pull/4149
    lg = "TERM=xterm-256color lazygit";
    # TODO: uncommet when nushell doesnt fail to build
    man = "batman";
    nix-switch =
      if pkgs.stdenv.hostPlatform.isDarwin then
        "sudo darwin-rebuild switch --flake ~/dotfiles"
      else
        "sudo nixos-rebuild switch --flake ~/dotfiles";
    svgo = "svgo --config=$HOME/.svgo.config.js";
    ffmpeg = "ffmpeg -hide_banner";
    cat = "bat -p";
    cd = "z";
    vim = "nvim";

    # Git
    ga = "git add .";
    gam = "git add . && git commit";
    gd = "git diff";
    gds = "git diff --staged";
    gl = "git log";
    glo = "git log --pretty=format:\"%h%x09%an%x09%ad%x09%s\"";
    gls = "git log --stat";
    gm = "git commit";
    gma = "git commit --amend";
    gp = "git push";
    gpl = "git pull";
    gro = "git restore";
    gs = "git status";

    # Clone a repo from GitHub via gh interactively
    gh-clone = "gh repo list --limit 50 | fzf --header \"Select a repo to clone\" | awk \"{print \\$1}\" | xargs gh repo clone";

    # Copy file to clipboard interactively
    fc = "find . -maxdepth 1 -type f -print0 | fzf --read0 --print0 --header \"Select file to copy\" | xargs -0 -I {} sh -c 'pbcopy < \"$1\"' _ {}";

    # Eza (defaults set by home-manager eza enable)
    # la = "eza -a";
    # ll = "eza -l";
    # lla = "eza -la";
    # ls = "eza";
    # lt = "eza --tree";
    ll = "eza -l --sort=modified";

    # clear
    c = "clear";

    # open here
    o = "open .";

    # fast dotfile editing
    dot = "zed ~/dotfiles";
  };
  homePath = config.home.homeDirectory;
  configDir = "${homePath}/dotfiles";
  dotfile = file: {
    source = config.lib.file.mkOutOfStoreSymlink "${configDir}/${file}";
  };
in
{
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    act # Run GitHub Actions locally
    age # Secure file encryption
    any-nix-shell # Run nix-shell in any directory
    atuin # Universal history
    # bitwarden-cli # CLI for my password manager
    btop # Resource monitor

    bun # Incredibly fast JavaScript runtime

    cloc # Count lines of code
    cloudflared # Cloudflare tunnel
    delta # Syntax-highlighter for git and diff output
    fd # Alternative to find
    ffmpeg_7 # Play, record, convert, and stream audio and video
    fnm # Node version manager
    gh # GitHub command-line tool
    git # Version control system
    # gitui # Terminal ui for git (temporarily disabled due to build failure with assembly code)
    gnused # GNU version of the famous stream editor
    gnutar # GNU version of the tar archiving utility
    go # Go programming language
    gcc15 # GCC 15 compiler
    google-cloud-sdk # Manage resources and applications hosted on Google Cloud
    helix # Post-modern modal text editor
    htop # Improved top (interactive process viewer)
    httpie # User-friendly HTTP client
    imagemagick # Manipulate images in many formats
    less # Pager program
    micro # Modern terminal-based text editor
    # micromamba # Environment manager (temporarily disabled due to build failure with fmt)
    neovim # Modern vim
    ngrok # Reverse proxy, secure tunnels to localhost
    nixfmt # Format nix files
    svgo # Optimize SVGs
    # nushell # Modern alternative shell

    pandoc # Document conversion
    texliveSmall # LaTeX distribution providing pdflatex, xelatex, etc.
    postgresql # Database server
    posting # API client for the terminal
    restic # Backup program
    sops # Editor of encrypted files
    tlrc # client for tldr: collaborative cheatsheets for console commands
    tree # Display directories as trees
    watch # Execute a program periodically
    yq # Process YAML, JSON, XML, CSV and properties documents

    zstd # Fast compression algorithm

    # Fun
    asciiquarium # Aquarium animation
    cmatrix # Matrix animation
    cowsay # Talking cow
    lolcat # Rainbow colors
    sl # Steam locomotive
  ];

  imports = [
    (import ../tmux/tmux.nix { inherit pkgs configDir; })
  ];

  home.file = {
    ".env.sh" = dotfile "shell/.env.sh";

    ".codex/AGENTS.md" = dotfile ".agents/AGENTS.md";

    ".claude/CLAUDE.md" = dotfile ".agents/AGENTS.md";
    ".claude/skills/" = dotfile ".agents/skills/";
    ".claude/settings.json" = dotfile "claude/settings.json";

    ".gemini/config/AGENTS.md" = dotfile ".agents/AGENTS.md";
    ".gemini/config/skills/" = dotfile ".agents/skills/";

    ".agents/" = dotfile ".agents/";

    ".config/opencode/opencode.jsonc" = dotfile "opencode/opencode.jsonc";
    ".config/opencode/plugin/my-plugins.ts" = dotfile "opencode/plugin/my-plugins.ts";

    ".finicky.ts" = dotfile "finicky/.finicky.ts";
    ".gitconfig" = dotfile "git/.gitconfig";
    ".gitignore" = dotfile "git/.gitignore";
    ".svgo.config.js" = dotfile "svgo/.svgo.config.js";
    ".vimrc" = dotfile "vim/.vimrc";

    ".config/atuin/config.toml" = dotfile "atuin/config.toml";
    ".config/ghostty/config" = dotfile "ghostty/config";
    ".config/gitui/key_bindings.ron" = dotfile "gitui/key_bindings.ron";
    ".config/gitui/theme.ron" = dotfile "gitui/theme.ron";
    ".config/helix/config.toml" = dotfile "helix/config.toml";
    ".config/helix/themes/my_theme.toml" = dotfile "helix/my_theme.toml";
    ".config/kitty/kitty.conf" = dotfile "kitty/kitty.conf";
    ".config/nix/nix.conf" = dotfile "nix/nix.conf";
    ".config/posting/config.yaml" = dotfile "posting/config.yaml";
    ".local/share/posting/themes/my_theme.yaml" = dotfile "posting/themes/my_theme.yaml";
    ".config/starship.toml" = dotfile "starship/starship.toml";

    # Yazi
    ".config/yazi/theme.toml" = dotfile "yazi/theme.toml";
    ".config/yazi/yazi.toml" = dotfile "yazi/yazi.toml";
    ".config/yazi/keymap.toml" = dotfile "yazi/keymap.toml";
    ".config/yazi/init.lua" = dotfile "yazi/init.lua";

    # Zed
    ".config/zed/keymap.json" = dotfile "zed/keymap.json";

    # Remove shell-login message
    ".hushlogin" = dotfile ".hushlogin";

    # Fish functions are managed via fish configuration, not symlinks
  };

  # This sets the `XDG_CONFIG_HOME` environment variable to `~/.config`.
  # For some programs (e.g. `sops`) on macOS this is needed, because they would otherwise look for their config files in `~/Library/Application Support`.
  xdg.enable = true;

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

  home.activation =
    { }
    # {
    #   atuinLogin = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    #     if [ -e ${homePath}/.local/share/atuin/session ]; then
    #       echo "Atuin session exists already"
    #     else
    #       echo "Logging in to Atuin server"
    #       echo | ${pkgs.atuin}/bin/atuin login \
    #         -u $(cat ${config.sops.secrets."atuin/username".path}) \
    #         -p $(cat ${config.sops.secrets."atuin/password".path})
    #     fi
    #   '';
    # }
    // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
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

      # copyChatGPTRestart = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      #   cp -R ${configDir}/macos/chatgpt.restart.plist ~/Library/LaunchAgents/
      # '';

      # I would prefer to symlink this file, but macOS seems to ignore symlinks in LaunchAgents
      copyTimematorRestart = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        cp -R ${configDir}/macos/timemator.restart.plist ~/Library/LaunchAgents/
      '';
    };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  # Disable man cache generation since we're not using a custom man package
  programs.man.generateCaches = false;

  programs.fish = {
    enable = true;
    shellInitLast = "source ~/dotfiles/fish/config.fish";
    shellAliases = shellAliases;
    interactiveShellInit = ''
      # Set dotfiles functions directory as the default functions directory
      set -g fish_function_path ~/dotfiles/fish/functions $fish_function_path
      set -g fish_functions_dir ~/dotfiles/fish/functions
    '';

    plugins = [
      {
        name = "fzf.fish";
        src = pkgs.fetchFromGitHub {
          owner = "PatrickF1";
          repo = "fzf.fish";
          rev = "v10.3";
          sha256 = "sha256-T8KYLA/r/gOKvAivKRoeqIwE2pINlxFQtZJHpOy9GMM=";
        };
      }
      {
        name = "sponge";
        src = pkgs.fetchFromGitHub {
          owner = "meaningful-ooo";
          repo = "sponge";
          rev = "1.1.0";
          sha256 = "sha256-MdcZUDRtNJdiyo2l9o5ma7nAX84xEJbGFhAVhK+Zm1w=";
        };
      }
      {
        name = "autopair.fish";
        src = pkgs.fetchFromGitHub {
          owner = "jorgebucaran";
          repo = "autopair.fish";
          rev = "1.0.4";
          sha256 = "sha256-s1o188TlwpUQEN3X5MxUlD/2CFCpEkWu83U9O+wg3VU=";
        };
      }
    ];
  };

  # programs.zsh = {
  #   enable = true;

  #   autosuggestion.enable = true;
  #   syntaxHighlighting.enable = true;

  #   initExtraFirst = ''
  #     # Set PATH and environment
  #     source ~/.env.sh
  #   '';

  #   initExtra = ''
  #     # Ignore commands in history that begin with a space
  #     # https://dev.to/epranka/hide-the-exported-env-variables-from-the-history-49ni
  #     export HISTCONTROL=ignorespace

  #     # Bind Alt+Left and Alt+Right to move between words
  #     bindkey "^[[1;3C" forward-word
  #     bindkey "^[[1;3D" backward-word

  #     # Setup Atuin
  #     eval "$(ATUIN_NOBIND=true atuin init zsh)"
  #     bindkey '^a' atuin-search

  #     # This adds a blank line before each command output for better readability
  #     function precmd { echo }
  #   '';

  #   shellAliases = shellAliases;

  #   antidote = {
  #     enable = true;
  #     plugins = [
  #       "wintermi/zsh-gcloud"
  #     ];
  #   };
  # };

  programs.gpg = {
    enable = true;
    publicKeys = [
      {
        source = ../gpg/leopold-gpg-public.asc;
        trust = 5;
      }
    ];
    settings = {
      # Use GPG agent
      "use-agent" = true;

      # Cipher and digest algorithms
      "cipher-algo" = "AES256";
      "digest-algo" = "SHA512";

      # Enable AEAD (Authenticated Encryption with Associated Data)
      "aead-algo" = "OCB";

      # Disable compression (security best practice)
      "compress-algo" = "none";

      # Personal preferences
      "personal-cipher-preferences" = "AES256";
      "personal-digest-preferences" = "SHA512";
      "personal-compress-preferences" = "none";

      # Disable weak/obsolete algorithms
      "disable-cipher-algo" = [
        "3DES"
        "CAST5"
        "IDEA"
        "BLOWFISH"
      ];

      # S2K (String-to-Key) settings for password-based encryption
      "s2k-mode" = "3";
      "s2k-digest-algo" = "SHA512";
      "s2k-count" = "65011712";
    };
  };

  services.gpg-agent = {
    enable = true;
    pinentry.package = if pkgs.stdenv.hostPlatform.isDarwin then pkgs.pinentry_mac else pkgs.pinentry;
  };

  services.ollama = {
    enable = true;
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    config = {
      hide_env_diff = true;
    };
  };

  programs.yazi = {
    enable = true;
  };

  # Universal prompt
  programs.starship = {
    enable = true;
  };

  # Modern replacement for 'ls'
  programs.eza = {
    enable = true;
    icons = "auto";
    git = true;
    extraOptions = [
      "--classify"
      "--group-directories-first"
      "--header"
      "--group"
      "--created"
      "--modified"
      "--octal-permissions"

      "--time-style"
      "long-iso"
    ];
    # would disable the default aliases
    # enableFishIntegration = false;
  };

  # Modern replacement for 'cd'
  programs.zoxide = {
    enable = true;
    # using shellAliases instead
    # options = [ "--cmd cd" ];
  };

  # Modern replacement for 'cat'
  programs.bat = {
    enable = true;
    config.theme = "Coldark-Dark";

    # TODO: uncommet when nushell doesnt fail to build
    extraPackages = with pkgs.bat-extras; [
      batman
    ];
  };

  programs.fzf = {
    enable = true;
    enableFishIntegration = false;
    package = pkgs.fzf.overrideAttrs (oldAttrs: {
      # The normal postInstall script installs shell integrations.
      # I don't want them, because I use the fish plugin `PatrickF1/fzf.fish`.
      postInstall = ''
        install bin/fzf-tmux $out/bin
        installManPage man/man1/fzf.1 man/man1/fzf-tmux.1
      '';
    });
  };

  programs.lazygit = {
    enable = true;
    settings = {
      promptToReturnFromSubprocess = false;
      git = {
        overrideGpg = true;
        diffRenderers = [
          {
            colorArg = "always";
            command = "delta --paging=never";
          }
        ];
        commit = {
          autoWrapCommitMessage = false;
        };
      };
      gui = {
        scrollHeight = 1;
        nerdFontsVersion = 3;
        statusPanelView = "allBranchesLog";
        showCommandLog = false;
        showBottomLine = true;
        theme = {
          activeBorderColor = [
            "#ee99a0"
            "bold"
          ];
          inactiveBorderColor = [ "#a5adcb" ];
          optionsTextColor = [ "#8aadf4" ];
          selectedLineBgColor = [ "#363a4f" ];
          cherryPickedCommitBgColor = [ "#494d64" ];
          cherryPickedCommitFgColor = [ "#ee99a0" ];
          unstagedChangesColor = [ "#ed8796" ];
          defaultFgColor = [ "#cad3f5" ];
          searchingActiveBorderColor = [ "#eed49f" ];
          authorColors = {
            "*" = "#b7bdf8";
          };
        };
      };
      update = {
        method = "never";
      };
    };
  };

  programs.worktrunk = {
    enable = true;
  };

  # dconf.settings = {
  #   "org/gnome/desktop/input-sources" = {
  #     xkb-options = [ "caps:escape" ];
  #   };

  #   "org/gnome/mutter" = {
  #     dynamic-workspaces = true;
  #     edge-tiling = true;
  #   };

  #   "org/gnome/shell/app-switcher" = {
  #     current-workspace-only = false;
  #   };

  #   "org/gnome/desktop/wm/keybindings" = {
  #     maximize = [ "<Control><Super>Return" ];
  #   };

  #   "org/gnome/mutter/keybindings" = {
  #     toggle-tiled-left = [ "<Control><Super>Left" ];
  #     toggle-tiled-right = [ "<Control><Super>Right" ];
  #   };

  #   "org/gnome/settings-daemon/plugins/media-keys" = {
  #     # This is the shortcut to lock the screen
  #     screensaver = [ "<Control><Alt>q" ];
  #   };

  # };
}
