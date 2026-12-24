# A machine someone sits at: graphical applications and fonts.
{
  config,
  lib,
  pkgs,
  distro,
  ...
}:
let
  cfg = config.module.desktop;
in
{
  imports = [
    (if distro == "nixos" then ./desktop-linux.nix else ./desktop-darwin.nix)
  ];

  options.module.desktop.enable = lib.mkEnableOption "graphical applications";

  config = lib.mkIf cfg.enable {
    prog.firefox.enable = true;
    prog.libreoffice.enable = true;
    prog.inkscape.enable = true;

    environment.systemPackages = with pkgs; [
      wezterm
      ffmpeg
    ];

    fonts.packages = with pkgs; [
      nerd-fonts.fira-code
      noto-fonts-lgc-plus
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
      unifont
      iosevka
      unifont_upper
      freefont_ttf
      liberation_ttf
      fira
      fira-code
      fira-code-symbols
      fira-sans
      fira-go
      fira-math
      gyre-fonts
      ipafont
      kochi-substitute
    ];
  };
}
