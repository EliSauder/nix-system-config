{
  config,
  lib,
  pkgs,
  distro,
  ...
}:
let
  cfg = config.prog.libreoffice;
in
{
  options.prog.libreoffice.enable = lib.mkEnableOption "LibreOffice";

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      {
        environment.systemPackages = [
          pkgs.hunspell
          pkgs.hunspellDicts.en_US
        ];
      }
      (
        if distro == "nixos" then
          { environment.systemPackages = [ pkgs.libreoffice-qt6 ]; }
        else
          {
            homebrew.casks = [
              "libreoffice"
              "libreoffice-language-pack"
            ];
          }
      )
    ]
  );
}
