{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.zip;
in
{
  options.prog.zip.enable = lib.mkEnableOption "zip";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.zip ];
  };
}
