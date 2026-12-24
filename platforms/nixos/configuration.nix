# What every NixOS machine starts from.
{
  inputs,
  uses,
  username,
  ...
}:
{
  imports = [
    inputs.musnix.nixosModules.musnix
    ../../modules
    ../../users/esauder.nix
  ];

  modules = {
    enable = true;
    inherit uses username;
  };
}
