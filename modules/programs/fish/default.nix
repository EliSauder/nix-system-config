{ config, lib, ... }:
{
  options.prog.fish.enable = lib.mkEnableOption "fish";

  config = lib.mkIf config.prog.fish.enable {
    programs.fish.enable = true;
  };
}
