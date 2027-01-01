{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.unzip;
in
{
  options.prog.unzip.enable = lib.mkEnableOption "unzip";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.unzip ];
  };
}
