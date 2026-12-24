{
  config,
  lib,
  hostName,
  ...
}:
let
  cfg = config.sys.networking;
in
{
  options.sys.networking = {
    enable = lib.mkEnableOption "the network, firewall and name resolution";
    manager = lib.mkOption {
      type = lib.types.enum [
        "networkmanager"
        "networkd"
      ];
      default = "networkd";
      description = "What sets up the interfaces: NetworkManager on a desktop, systemd-networkd on a server.";
    };
    allowPing = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Whether to answer pings.";
    };
  };

  config = lib.mkIf cfg.enable {
    # the machine's name in flake.nix
    networking.hostName = hostName;
    networking.firewall.enable = true;
    networking.firewall.allowPing = cfg.allowPing;
    networking.nftables.enable = true;

    networking.networkmanager.enable = cfg.manager == "networkmanager";
    networking.useNetworkd = cfg.manager == "networkd";

    services.resolved = {
      enable = true;
      settings.Resolve = {
        Domains = [ "~." ];
        FallbackDNS = [
          "1.1.1.1"
          "1.0.0.1"
          "8.8.8.8"
          "8.4.4.8"
        ];
        DNSOverTLS = "opportunistic";
      };
    };
  };
}
