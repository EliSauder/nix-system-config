# Games, chat and other things that aren't work.
{ config, lib, ... }:
let
  cfg = config.module.personal;
in
{
  options.module.personal.enable = lib.mkEnableOption "personal applications";

  config = lib.mkIf cfg.enable {
    prog.steam.enable = true;
    prog.discord.enable = true;
    prog.obs-studio.enable = true;
    prog.tor-browser.enable = true;

    # Syncthing itself comes from the dotfiles
    sys.syncthingFirewall.enable = true;
  };
}
