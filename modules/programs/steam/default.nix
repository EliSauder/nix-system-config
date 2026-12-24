{
  config,
  lib,
  pkgs,
  distro,
  ...
}:
let
  cfg = config.prog.steam;
in
{
  options.prog.steam.enable = lib.mkEnableOption "Steam";

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs (distro == "nixos") {
      modules.unfree = [
        "steam"
        "steam-unwrapped"
      ];
      environment.systemPackages = [
        pkgs.steam
        pkgs.steam-run
        pkgs.steam-unwrapped
      ];
      programs.steam = {
        enable = true;
        protontricks.enable = true;
      };
    }
  );
}
