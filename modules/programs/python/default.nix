{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.python;
in
{
  options.prog.python.enable = lib.mkEnableOption "Python 3";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.python3 ];
  };
}
