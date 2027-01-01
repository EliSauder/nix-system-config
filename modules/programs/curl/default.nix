{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.curl;
in
{
  options.prog.curl.enable = lib.mkEnableOption "curl";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.curl ];
  };
}
