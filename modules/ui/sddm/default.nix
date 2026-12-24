{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.ui.sddm;
in
{
  options = {
    ui.sddm.enable = lib.mkEnableOption "Enable sddm";
  };
  config = lib.mkIf cfg.enable {
    services.displayManager.sddm = {
      enable = true;
      wayland.enable = true;
      autoNumlock = true;
      enableHidpi = true;
    };
  };
}
