{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.hw.native-instruments.enable = lib.mkEnableOption "access to Native Instruments controllers for whoever is logged in";

  config = lib.mkIf config.hw.native-instruments.enable {
    # A package, not extraRules: those land in 99-local.rules, too late for
    # uaccess to take effect.
    services.udev.packages = [
      (pkgs.writeTextDir "lib/udev/rules.d/70-native-instruments.rules" ''
        SUBSYSTEM=="hidraw", ATTRS{idVendor}=="17cc", MODE="0660", TAG+="uaccess"
        SUBSYSTEM=="usb", ATTR{idVendor}=="17cc", MODE="0660", TAG+="uaccess"
      '')
    ];
  };
}
