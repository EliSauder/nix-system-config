# Music production: low-latency audio and Windows plugins.
{
  config,
  lib,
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
      # No yabridge here: vstenv installs its own, built for its Wine, and would
      # pick up a system-wide one instead.
      prog.vstenv.enable = true;
    }
  );
}
