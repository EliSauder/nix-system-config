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
      # No yabridge here: vstenv installs its own, built for its Wine, and would
      # pick up a system-wide one instead.
      prog.vstenv.enable = true;
    }
  );
}
