{
  config,
  lib,
  pkgs,
  options,
  ...
}:
{
  imports = [
    ./shared.nix
    ./boot/systemd.nix
    ./boot/kernelOptions.nix
    ./networkingsvcs.nix
    ./timesync.nix
    ./sound.nix
    ./bluetooth.nix
    ./i18n.nix
    ./dconf.nix
    ./security.nix
    ./browser-connector.nix
  ];

  bootmng.systemd.enable = true;

  prog.dconf.enable = true;

  timesync.enable = true;
  pipewire.enable = true;
  networkingsvcs.enable = true;
}
