{ lib, isLinux, ... }:
{
  imports = [
    ./fonts.nix
  ]
  ++ lib.optionals isLinux [
    ./boot.nix
    ./networking.nix
    ./ntsync.nix
  ];
}
