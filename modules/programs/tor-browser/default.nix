{
  config,
  lib,
  pkgs,
  distro,
  ...
}:
let
  cfg = config.prog.tor-browser;
in
{
  options.prog.tor-browser.enable = lib.mkEnableOption "Tor Browser";

  config = lib.mkIf cfg.enable (
    if distro == "nixos" then
      { environment.systemPackages = [ pkgs.tor-browser ]; }
    else
      { homebrew.casks = [ "tor-browser" ]; }
  );
}
