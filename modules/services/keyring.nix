{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.svc.keyring.enable = lib.mkEnableOption "GNOME Keyring, unlocked at login, and YubiKeys";

  config = lib.mkIf config.svc.keyring.enable {
    services.udev.packages = [ pkgs.yubikey-personalization ];
    services.gnome.gnome-keyring.enable = true;

    security.polkit.enable = true;
    security.pam.mount.enable = true;
    security.pam.services = {
      hyprlock.enableGnomeKeyring = true;
      sddm.enableGnomeKeyring = true;
      greetd.enableGnomeKeyring = true;
    };
  };
}
