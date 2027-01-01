{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.wget;
in
{
  options.prog.wget.enable = lib.mkEnableOption "wget";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.wget ];
  };
}
