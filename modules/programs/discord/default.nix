{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.discord;
in
{
  options.prog.discord.enable = lib.mkEnableOption "Discord";

  config = lib.mkIf cfg.enable {
    modules.unfree = [ "discord" ];
    environment.systemPackages = [ pkgs.discord ];
  };
}
