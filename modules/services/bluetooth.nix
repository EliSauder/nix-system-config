{ config, lib, ... }:
{
  options.svc.bluetooth.enable = lib.mkEnableOption "Bluetooth";

  config = lib.mkIf config.svc.bluetooth.enable {
    hardware.bluetooth.enable = true;
    hardware.bluetooth.powerOnBoot = true;
    services.blueman.enable = true;
  };
}
