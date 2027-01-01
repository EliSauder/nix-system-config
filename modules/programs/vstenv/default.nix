# What vstenv (Windows music software: https://github.com/dguedry/vstenv) needs
# from the system. vstenv itself is not installed here.
#
# It also needs real-time limits for the `audio` group, which musnix sets
# (uses/audio.nix), and graphics and XWayland, which a desktop has.
{
  config,
  lib,
  pkgs,
  distro,
  ...
}:
let
  cfg = config.prog.vstenv;
in
{
  options.prog.vstenv.enable = lib.mkEnableOption "the system settings vstenv needs";

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs (distro == "nixos") {
      svc.pipewire.enable = true;

      # Wine's fast waits: Kontakt uses less CPU and stutters less
      boot.kernelModules = [ "ntsync" ];

      # Native Instruments controllers. A package, not extraRules: those land in
      # 99-local.rules, too late for uaccess to take effect.
      services.udev.packages = [
        (pkgs.writeTextDir "lib/udev/rules.d/70-vstenv-native-instruments.rules" ''
          SUBSYSTEM=="hidraw", ATTRS{idVendor}=="17cc", MODE="0660", TAG+="uaccess"
          SUBSYSTEM=="usb", ATTR{idVendor}=="17cc", MODE="0660", TAG+="uaccess"
        '')
      ];
    }
  );
}
