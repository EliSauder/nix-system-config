{
  config,
  lib,
  isDarwin,
  ...
}:
let
  cfg = config.prog.blackhole;
in
{
  options.prog.blackhole.enable = lib.mkEnableOption "BlackHole";

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs isDarwin {
      homebrew.casks = [
        "blackhole-16ch"
      ];
    }
  );
}
