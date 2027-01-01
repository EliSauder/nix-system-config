{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.openssl;
in
{
  options.prog.openssl.enable = lib.mkEnableOption "the openssl command";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.openssl ];
  };
}
