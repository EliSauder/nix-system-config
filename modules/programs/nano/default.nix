{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.nano;
in
{
  options.prog.nano.enable = lib.mkEnableOption "nano";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.nano ];
  };
}
