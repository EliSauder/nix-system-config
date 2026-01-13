{
  config,
  pkgs,
  lib,
  options,
  ...
}:
let
  cfg = config.prog.winbox;
in
{
  options.prog = {
    winbox.enable = lib.mkEnableOption "Enable winbox";
  };

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs (options ? homebrew.casks) {
      homebrew.casks = [
        "winbox"
      ];
    }
    // lib.optionalAttrs (options ? programs.winbox) {
      programs.winbox = {
        enable = true;
        package = pkgs.winbox4;
        openFirewall = true;
      };
    }
  );
}
