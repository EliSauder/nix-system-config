# The kernel's Windows-style synchronization, which recent Wine uses: programs
# and plugins with many threads (Kontakt) take less CPU and stutter less.
{ config, lib, ... }:
{
  options.sys.ntsync.enable = lib.mkEnableOption "ntsync, for Wine";

  config = lib.mkIf config.sys.ntsync.enable {
    boot.kernelModules = [ "ntsync" ];
  };
}
