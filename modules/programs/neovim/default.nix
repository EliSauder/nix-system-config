{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.neovim;
in
{
  options.prog.neovim.enable = lib.mkEnableOption "Neovim";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.neovim ];
  };
}
