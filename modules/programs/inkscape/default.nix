{
  config,
  lib,
  pkgs,
  isLinux,
  ...
}:
let
  cfg = config.prog.inkscape;
in
{
  options.prog.inkscape.enable = lib.mkEnableOption "Inkscape";

  config = lib.mkIf cfg.enable (
    if isLinux then
      {
        environment.systemPackages = [
          pkgs.inkscape-with-extensions
          pkgs.inkscape-extensions.inkcut
          pkgs.inkscape-extensions.hexmap
          pkgs.inkscape-extensions.textext
          pkgs.inkscape-extensions.silhouette
        ];
      }
    else
      { homebrew.casks = [ "inkscape" ]; }
  );
}
