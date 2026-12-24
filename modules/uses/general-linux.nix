{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.module.general.enable {
    sys.boot.enable = true;
    sys.networking.enable = true;
    svc.chrony.enable = true;

    i18n.defaultLocale = "en_US.UTF-8";

    nix.settings.trusted-users = [
      "root"
      "@wheel"
    ];

    environment.systemPackages = [
      pkgs.nfs-utils
      pkgs.libgcc
    ];
  };
}
