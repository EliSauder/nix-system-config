{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.p7zip;
in
{
  options.prog.p7zip.enable = lib.mkEnableOption "7-Zip";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.p7zip ];
  };
}
