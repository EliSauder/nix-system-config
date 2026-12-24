{
  config,
  lib,
  pkgs,
  distro,
  ...
}:
let
  cfg = config.prog.discord;
in
{
  options.prog.discord.enable = lib.mkEnableOption "Discord";

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs (distro == "nixos") {
      modules.unfree = [ "discord" ];
      environment.systemPackages = [ pkgs.discord ];
    }
  );
}
