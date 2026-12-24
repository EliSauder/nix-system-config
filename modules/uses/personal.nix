# Games, chat and other things that aren't work.
{
  config,
  lib,
  distro,
  ...
}:
let
  cfg = config.module.personal;
in
{
  options.module.personal.enable = lib.mkEnableOption "personal applications";

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      {
        prog.steam.enable = true;
        prog.discord.enable = true;
        prog.obs-studio.enable = true;
        prog.tor-browser.enable = true;
      }
      (lib.optionalAttrs (distro == "nixos") {
        services.syncthing = {
          enable = true;
          openDefaultPorts = true;
        };
      })
    ]
  );
}
