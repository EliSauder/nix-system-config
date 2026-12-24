{
  lib,
  pkgs,
  distro,
  ...
}:
{
  users.users.esauder = {
    shell = pkgs.fish;
    home = if distro == "darwin" then "/Users/esauder" else "/home/esauder";
  }
  // lib.optionalAttrs (distro == "nixos") {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "audio"
      "realtime"
    ];
  };
}
// lib.optionalAttrs (distro == "darwin") {
  system.primaryUser = "esauder";
}
