{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.tree;
in
{
  options.prog.tree.enable = lib.mkEnableOption "tree";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.tree ];
  };
}
