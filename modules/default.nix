# Turns a machine's `uses` (flake.nix) into the modules in uses/. Everything
# else here only defines options, off by default, for the uses and the hosts
# to turn on.
{
  config,
  lib,
  distro,
  ...
}:
let
  cfg = config.modules;
  known = [
    "desktop"
    "personal"
    "development"
    "audio"
    "server"
    "storage"
  ];
  has = use: builtins.elem use cfg.uses;
in
{
  imports = [
    ./uses
    ./programs
  ]
  ++ lib.optionals (distro == "nixos") [
    ./hardware
    ./services
    ./system
    ./ui
  ];

  options.modules = {
    enable = lib.mkEnableOption "the modules for this machine's uses";
    uses = lib.mkOption {
      type = lib.types.listOf (lib.types.enum known);
      default = [ ];
      description = "What this machine is used for; every machine also gets `general`.";
    };
    username = lib.mkOption {
      type = lib.types.str;
      default = "esauder";
      description = "The machine's main user.";
    };
    unfree = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Names of the unfree packages allowed; each module lists its own.";
    };
  };

  config = lib.mkIf cfg.enable {
    nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) cfg.unfree;

    module = {
      general.enable = true;
      desktop.enable = has "desktop";
      personal.enable = has "personal";
      development.enable = has "development";
      audio.enable = has "audio";
      server.enable = has "server";
      storage.enable = has "storage";
    };

    assertions =
      map
        (use: {
          assertion = distro == "nixos" || !(has use);
          message = "modules.uses: ${use} is only for NixOS";
        })
        [
          "audio"
          "server"
          "storage"
        ];
  };
}
