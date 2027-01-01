{
  config,
  pkgs,
  options,
  lib,
  ...
}:
let
  cfg = config.prog.tor-browser;
  isLinux = pkgs.stdenv.isLinux;
in
{
  options.prog = {
    tor-browser.enable = lib.mkEnableOption "Enable Tor Browser";
  };

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs (options ? homebrew.casks) {
      homebrew.casks = [
        "tor-browser"
      ];
    }
    // lib.mkIf isLinux {
      environment.systemPackages = [
        pkgs.tor-browser
      ];
    }
  );
}
