{ config, lib, ... }:
let
  cfg = config.svc.chrony;
in
{
  options.svc.chrony = {
    enable = lib.mkEnableOption "time synchronisation with chrony";
    servers = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [
        "0.pool.ntp.org"
        "1.pool.ntp.org"
        "2.pool.ntp.org"
        "3.pool.ntp.org"
      ];
      description = "The time servers to use.";
    };
  };

  config = lib.mkIf cfg.enable {
    services.chrony = {
      enable = true;
      servers = cfg.servers;
    };
  };
}
