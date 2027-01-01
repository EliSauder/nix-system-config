{ config, lib, ... }:
{
  options.prog.tmux.enable = lib.mkEnableOption "tmux";

  config = lib.mkIf config.prog.tmux.enable {
    programs.tmux.enable = true;
  };
}
