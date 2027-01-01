{ lib, isLinux, ... }:
{
  imports = [
    ./fonts.nix
    ./syncthing-firewall.nix
  ]
  ++ lib.optionals isLinux [
    ./boot.nix
    ./networking.nix
    ./ntsync.nix
  ];
}
