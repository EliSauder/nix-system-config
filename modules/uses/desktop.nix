# A machine someone sits at: graphical applications and fonts.
{
  config,
  lib,
  isLinux,
  ...
}:
let
  cfg = config.module.desktop;
in
{
  imports = [
    (if isLinux then ./desktop-linux.nix else ./desktop-darwin.nix)
  ];

  options.module.desktop.enable = lib.mkEnableOption "graphical applications";

  config = lib.mkIf cfg.enable {
    prog.firefox.enable = true;
    prog.libreoffice.enable = true;
    prog.inkscape.enable = true;
    prog.wezterm.enable = true;
    prog.ffmpeg.enable = true;

    sys.fonts = {
      enable = true;
      categories = [
        "nerdfont"
        "programming"
        "text"
        "math"
        "emoji"
        "fallback"
      ];
      scripts = [
        "latin"
        "greek"
        "cyrillic"
        "chinese"
        "japanese"
        "korean"
      ];
    };
  };
}
