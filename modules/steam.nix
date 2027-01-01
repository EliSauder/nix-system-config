{
  config,
  lib,
  options,
  pkgs,
  ...
}:
let
  cfg = config.prog.steam;
in
{
  options.prog = {
    steam.enable = lib.mkEnableOption "Enable steam";
  };

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs (options ? homebrew.casks) {
      homebrew.casks = [
        "steam"
      ];
    }
    // lib.optionalAttrs (options ? programs.steam) {
      environment.systemPackages = [
        pkgs.steam
        pkgs.steam-run
        pkgs.steam-unwrapped
      ];
      programs.steam = {
        enable = true;
        protontricks.enable = true;
      };
    }
  );
}
