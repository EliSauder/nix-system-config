{
  config,
  lib,
  pkgs,
  isLinux,
  ...
}:
let
  cfg = config.prog.winbox;
in
{
  options.prog.winbox.enable = lib.mkEnableOption "WinBox";

  config = lib.mkIf cfg.enable (
    if isLinux then
      {
        modules.unfree = [ "winbox" ];
        programs.winbox = {
          enable = true;
          package = pkgs.winbox4;
          openFirewall = true;
        };
      }
    else
      { homebrew.casks = [ "winbox" ]; }
  );
}
