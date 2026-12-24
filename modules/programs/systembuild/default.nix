# `systembuild`: rebuild this machine from its checkout of this repository
# and switch to it, as `homebuild` does for the dotfiles. Extra arguments go
# to the rebuild (`systembuild --show-trace`).
{
  config,
  lib,
  pkgs,
  distro,
  hostName,
  ...
}:
let
  cfg = config.prog.systembuild;
  flake = lib.escapeShellArg "${cfg.flakeDir}#${hostName}";
  bin = "/run/current-system/sw/bin";
in
{
  options.prog.systembuild = {
    enable = lib.mkEnableOption "the systembuild command";
    flakeDir = lib.mkOption {
      type = lib.types.str;
      # /etc is a link to /private/etc on macOS, which Nix refuses to follow
      default = if distro == "darwin" then "/private/etc/nix-darwin" else "/etc/nixos";
      description = "Where this machine keeps its checkout of this repository.";
    };
    cores = lib.mkOption {
      type = lib.types.ints.unsigned;
      default = 6;
      description = "Cores each build may use (0: all of them).";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      (pkgs.writeShellScriptBin "systembuild" (
        if distro == "darwin" then
          ''exec sudo ${bin}/darwin-rebuild switch --flake ${flake} --cores ${toString cfg.cores} "$@"''
        else
          # evaluates and builds as the user; only the switch is root's
          ''exec ${bin}/nixos-rebuild switch --sudo --flake ${flake} --cores ${toString cfg.cores} "$@"''
      ))
    ];
  };
}
