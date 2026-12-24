# A machine without a screen, reached over SSH. Its addresses are its host's
# (hosts/<name>), and so are the keys that may log in. Not together with
# `desktop`: the two set sys.networking.manager differently, which Nix refuses.
{
  config,
  lib,
  pkgs,
  distro,
  ...
}:
let
  cfg = config.module.server;
in
{
  options.module.server.enable = lib.mkEnableOption "a headless server";

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs (distro == "nixos") {
      svc.openssh.enable = true;

      sys.networking = {
        manager = "networkd";
        allowPing = true;
      };

      time.timeZone = "UTC";

      # nobody is there to see a suspended machine
      systemd.targets = lib.genAttrs [ "sleep" "suspend" "hibernate" "hybrid-sleep" ] (_: {
        enable = false;
      });

      environment.systemPackages = with pkgs; [
        pciutils
        usbutils
        ethtool
        ipmitool
        lm_sensors
        tcpdump
      ];
    }
  );
}
