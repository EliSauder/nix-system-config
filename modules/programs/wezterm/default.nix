{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.prog.wezterm;
in
{
  options.prog.wezterm.enable = lib.mkEnableOption "WezTerm";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.wezterm ];
  };
}
