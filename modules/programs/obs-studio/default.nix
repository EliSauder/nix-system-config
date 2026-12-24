{
  config,
  lib,
  pkgs,
  distro,
  ...
}:
let
  cfg = config.prog.obs-studio;
in
{
  options.prog.obs-studio.enable = lib.mkEnableOption "OBS, with a virtual camera on NixOS";

  config = lib.mkIf cfg.enable (
    if distro == "nixos" then
      {
        programs.obs-studio = {
          enable = true;
          plugins = with pkgs.obs-studio-plugins; [
            obs-vintage-filter
            obs-tuna
            input-overlay
            obs-backgroundremoval
            wlrobs
            obs-pipewire-audio-capture
            obs-vkcapture
            obs-vaapi
          ];
        };

        boot.extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
        boot.kernelModules = [ "v4l2loopback" ];
        boot.extraModprobeConfig = ''
          options v4l2loopback devices=1 video_nr=1 card_label="OBS Cam" exclusive_caps=1
        '';
      }
    else
      { homebrew.casks = [ "obs" ]; }
  );
}
