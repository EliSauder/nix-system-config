{
  config,
  lib,
  ...
}:
let
  cfg = config.module.general;
in
{
  # Only here: on NixOS, general-linux.nix trusts all of @wheel.
  options.module.general.users = lib.mkOption {
    type = lib.types.attrsOf (
      lib.types.submodule {
        options.trusted = lib.mkEnableOption ''
          trusting this user in Nix, so that their own nix.conf and flakes can
          add binary caches. This makes them effectively root to Nix
        '';
      }
    );
    default = { };
    description = "Settings per user, by user name. Doesn't create the users.";
  };

  config = lib.mkIf cfg.enable {
    # root is already in nix-darwin's default, which this adds to
    nix.settings.trusted-users = builtins.attrNames (lib.filterAttrs (_: user: user.trusted) cfg.users);
  };
}
