{
  config,
  lib,
  pkgs,
  distro,
  ...
}:
let
  cfg = config.prog.wine;
in
{
  options.prog.wine.enable = lib.mkEnableOption "Wine";

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs (distro == "nixos") {
      environment.systemPackages = [
        pkgs.wineWowPackages.stable
        pkgs.wine
        pkgs.wine64
        pkgs.winetricks
      ];
    }
  );
}
