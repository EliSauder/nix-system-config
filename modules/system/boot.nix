{ config, lib, ... }:
{
  options.sys.boot.enable = lib.mkEnableOption "booting with systemd-boot (UEFI)";

  config = lib.mkIf config.sys.boot.enable {
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
  };
}
