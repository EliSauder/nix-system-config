{
  config,
  lib,
  distro,
  ...
}:
let
  cfg = config.prog.blackhole;
in
{
  options.prog.blackhole.enable = lib.mkEnableOption "BlackHole";

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs (distro == "darwin") {
      homebrew.casks = [
        "blackhole-16ch"
      ];
    }
  );
}
