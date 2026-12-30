{
  config,
  lib,
  ...
}:
let
  cfg = config.prog.blackhole;
in
{
  options.prog.blackhole.enable = lib.mkEnableOption "BlackHole";

  config = lib.mkIf cfg.enable {
    homebrew.casks = [
      "blackhole-16ch"
    ];
  };
}
