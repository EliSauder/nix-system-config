{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.module.desktop.enable {
    environment.systemPackages = [ pkgs.findutils ];

    prog.blackhole.enable = true;
  };
}
