{
  description = "NixOS and nix-darwin system configurations";

  nixConfig = {
    extra-substituters = [
      "https://hyprland.cachix.org"
      "https://nix-community.cachix.org"
      "https://nix-gaming.cachix.org"
      "https://cache.nixos.org"
    ];
    extra-trusted-public-keys = [
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4="
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixpkgs-unstable";

    hyprland.url = "github:hyprwm/Hyprland";

    musnix.url = "github:musnix/musnix";

    nix-darwin.url = "github:LnL7/nix-darwin/nix-darwin-26.05";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
    homebrew-core = {
      url = "github:homebrew/homebrew-core";
      flake = false;
    };
    homebrew-cask = {
      url = "github:homebrew/homebrew-cask";
      flake = false;
    };
    aspect = {
      url = "github:aspect-build/homebrew-aspect";
      flake = false;
    };
  };

  outputs =
    inputs@{ nixpkgs, nix-darwin, ... }:
    let
      # What every module can take as an argument. `isLinux`, `isDarwin` and
      # `distro` are arguments rather than options so that `imports` can depend
      # on them: NixOS and nix-darwin don't have the same options. A module can't
      # use its own `pkgs.stdenv` for that: `pkgs` is made from the configuration,
      # so which options it sets can't depend on `pkgs` (infinite recursion).
      specialArgs =
        {
          hostName,
          system,
          distro,
          uses,
          username,
        }:
        {
          inherit
            inputs
            hostName
            distro
            uses
            username
            ;
          inherit (nixpkgs.legacyPackages.${system}.stdenv) isLinux isDarwin;
          pkgs-unstable = import inputs.nixpkgs-unstable { inherit system; };
        };

      mkNixos =
        hostName:
        {
          uses,
          system ? "x86_64-linux",
          username ? "esauder",
        }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = specialArgs {
            inherit
              hostName
              system
              uses
              username
              ;
            distro = "nixos";
          };
          modules = [
            ./platforms/nixos/configuration.nix
            ./hosts/${hostName}/configuration.nix
          ];
        };

      mkDarwin =
        hostName:
        {
          uses,
          system ? "aarch64-darwin",
          username ? "esauder",
        }:
        nix-darwin.lib.darwinSystem {
          inherit system;
          specialArgs = specialArgs {
            inherit
              hostName
              system
              uses
              username
              ;
            distro = "darwin";
          };
          modules = [
            ./platforms/darwin/configuration.nix
            ./hosts/${hostName}/configuration.nix
          ];
        };
    in
    {
      # A machine is its name (also its host name, and its directory in
      # hosts/) and what it is used for (modules/uses).
      nixosConfigurations = builtins.mapAttrs mkNixos {
        dt-thinker-gear.uses = [
          "desktop"
          "personal"
          "development"
          "audio"
        ];
        dt-captive-snack.uses = [
          "desktop"
          "personal"
          "development"
          "audio"
        ];
      };

      darwinConfigurations = builtins.mapAttrs mkDarwin {
        lt-yard-boy.uses = [
          "desktop"
          "personal"
          "development"
        ];
      };
    };
}
