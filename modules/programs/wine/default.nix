{
  config,
  lib,
  pkgs,
  isLinux,
  ...
}:
let
  cfg = config.prog.wine;
in
{
  options.prog.wine.enable = lib.mkEnableOption "Wine";

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs isLinux {
      environment.systemPackages = [
        pkgs.wineWowPackages.stable
        pkgs.wine
        pkgs.wine64
        pkgs.winetricks
      ];
    }
  );
}
