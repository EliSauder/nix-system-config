# Music production: low-latency audio and Windows plugins.
{
  config,
  lib,
  isLinux,
  ...
}:
let
  cfg = config.module.audio;
in
{
  options.module.audio.enable = lib.mkEnableOption "music production";

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs isLinux {
      musnix.enable = true;
      svc.pipewire.enable = true;

      # For Windows plugins. vstenv, which runs them, is installed from the
      # dotfiles. No yabridge here: vstenv brings its own, built for its Wine,
      # and would pick up a system-wide one instead.
      sys.ntsync.enable = true;
      hw.native-instruments.enable = true;
    }
  );
}
