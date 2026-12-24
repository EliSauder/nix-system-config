# A host of SAS/SATA disks: the tools to identify and test them. ZFS and the
# cluster stack are fsz-ctl's (its NixOS module), not this module's.
{
  config,
  lib,
  pkgs,
  distro,
  ...
}:
let
  cfg = config.module.storage;
in
{
  options.module.storage.enable = lib.mkEnableOption "disk tools";

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs (distro == "nixos") {
      environment.systemPackages = with pkgs; [
        sg3_utils
        lsscsi
        smartmontools
        nvme-cli
        hdparm
        parted
      ];
    }
  );
}
