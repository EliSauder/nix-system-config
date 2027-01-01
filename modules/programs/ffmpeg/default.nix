{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.ffmpeg;
in
{
  options.prog.ffmpeg.enable = lib.mkEnableOption "FFmpeg";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.ffmpeg ];
  };
}
