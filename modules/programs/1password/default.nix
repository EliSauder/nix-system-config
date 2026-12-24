{
  config,
  lib,
  pkgs,
  distro,
  ...
}:
let
  cfg = config.prog.onepassword;
in
{
  options.prog.onepassword.enable = lib.mkEnableOption "1Password";

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs (distro == "nixos") {
      modules.unfree = [
        "1password"
        "1password-cli"
      ];
      programs._1password.enable = true;
      programs._1password-gui = {
        enable = true;
        polkitPolicyOwners = [ config.modules.username ];
      };
    }
  );
}
