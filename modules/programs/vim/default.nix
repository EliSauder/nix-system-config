{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.vim;
in
{
  options.prog.vim.enable = lib.mkEnableOption "Vim";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.vim ];
  };
}
