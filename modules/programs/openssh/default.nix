{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.openssh;
in
{
  options.prog.openssh.enable = lib.mkEnableOption "the SSH client and its tools";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.openssh ];
  };
}
