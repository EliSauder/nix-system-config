{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.git;
in
{
  options.prog.git.enable = lib.mkEnableOption "Git";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.git ];
  };
}
