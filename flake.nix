{
  description = "Leopolds dotfiles";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/release-25.11";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flake-utils.url = "github:numtide/flake-utils";
    # Not following our nixpkgs, so its packages come prebuilt from cache.numtide.com.
    llm-agents.url = "github:numtide/llm-agents.nix";
    # Prebuilt Rex server and its Home Manager module, from the channel the Mac app uses.
    rex = {
      url = "https://pkgs.superlogical.com/rex/nix/preview.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dotfiles-secrets = {
      url = "git+ssh://git@github.com/polderleo/dotfiles-secrets?shallow=1";
      flake = false;
    };
  };

  outputs =
    inputs:
    let
      darwinSystem = "aarch64-darwin";
      linuxSystem = "x86_64-linux";

      myNixpkgs =
        system:
        import inputs.nixpkgs {
          inherit system;
          config.allowUnfree = true;
          overlays = [
            # Disable direnv check since it doesnt work 28.04.2026
            (final: prev: {
              direnv = prev.direnv.overrideAttrs (_old: {
                doCheck = false;
              });

              # nixpkgs-unstable is still on 1.3.13; pin the official 1.4.0 release on the Mac.
              bun =
                if prev.stdenv.hostPlatform.isDarwin then
                  prev.bun.overrideAttrs (_old: rec {
                    version = "1.4.0";
                    src = prev.fetchurl {
                      url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-aarch64.zip";
                      hash = "sha256-xmnpf2Fk4cluBwF0jbmN+ndJKQjL2DlMdVcTSnNd44E=";
                    };
                  })
                else
                  prev.bun;

              # tmux 3.7c requires an explicit jemalloc choice on Darwin (calloc bug).
              # Upstream: https://github.com/NixOS/nixpkgs/pull/555604
              tmux = prev.tmux.overrideAttrs (old: {
                buildInputs =
                  (old.buildInputs or [ ]) ++ prev.lib.optionals prev.stdenv.hostPlatform.isDarwin [ prev.jemalloc ];
                configureFlags =
                  (old.configureFlags or [ ])
                  ++ prev.lib.optionals prev.stdenv.hostPlatform.isDarwin [ "--enable-jemalloc" ];
              });
            })
          ];
        };

      secretsPath = builtins.toString inputs.dotfiles-secrets;

      homeModules = [
        ./tmux/tmux-module.nix
        ./nix/home.nix
      ];

      darwinSystemConfig = inputs.nix-darwin.lib.darwinSystem {
        system = darwinSystem;
        specialArgs = {
          pkgs = myNixpkgs darwinSystem;
        };
        modules = [
          ./nix/darwin.nix
          inputs.home-manager.darwinModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              users.ldsr.imports = homeModules ++ [
                inputs.sops-nix.homeManagerModules.sops
                ./nix/home-darwin.nix
              ];
              extraSpecialArgs = {
                inherit secretsPath;
              };
            };
          }
        ];
      };

      # Standalone Home Manager for Linux machines where I only get a user account.
      linuxHomeConfig = inputs.home-manager.lib.homeManagerConfiguration {
        pkgs = myNixpkgs linuxSystem;
        modules = homeModules ++ [
          inputs.rex.homeManagerModules.default
          ./nix/home-linux.nix
        ];
        extraSpecialArgs = {
          llmAgents = inputs.llm-agents.packages.${linuxSystem};
        };
      };
    in
    inputs.flake-utils.lib.eachSystem [ darwinSystem linuxSystem ] (
      system:
      let
        pkgs = inputs.nixpkgs.legacyPackages.${system};
      in
      {
        formatter = pkgs.nixfmt;

        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            nixd
            nixfmt
            sops
            age
          ];
        };
      }
    )
    // {
      darwinConfigurations."Leopolds-MacBook-Air" = darwinSystemConfig;

      # `home-manager switch --flake ~/dotfiles` picks this by username.
      homeConfigurations.ldsr = linuxHomeConfig;
    };
}
