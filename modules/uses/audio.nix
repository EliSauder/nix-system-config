# Music production: low-latency audio and Windows plugins.
{
  config,
  lib,
  pkgs,
  distro,
  ...
}:
let
  cfg = config.module.audio;
in
{
  options.module.audio.enable = lib.mkEnableOption "music production";

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs (distro == "nixos") {
      musnix.enable = true;
      prog.vstenv.enable = true;

      environment.systemPackages = with pkgs; [
        yabridge
        yabridgectl
      ];
    }
  );
}
