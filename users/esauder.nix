{
  lib,
  pkgs,
  isDarwin,
  isLinux,
  ...
}:
{
  users.users.esauder = {
    shell = pkgs.fish;
    home = if isDarwin then "/Users/esauder" else "/home/esauder";
  }
  // lib.optionalAttrs isLinux {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "audio"
      "realtime"
    ];
  };
}
// lib.optionalAttrs isDarwin {
  system.primaryUser = "esauder";

  module.general.users = {
    esauder.trusted = true;
    # esauder's new name
    emarusawa.trusted = true;
  };
}
