{
  config,
  lib,
  ...
}:
{
  options.hw.nvidia.enable = lib.mkEnableOption "an NVIDIA graphics card";

  config = lib.mkIf config.hw.nvidia.enable {
    modules.unfree = [
      "nvidia-x11"
      "nvidia-settings"
    ];

    hardware.graphics.enable = true;
    hardware.nvidia = {
      modesetting.enable = true;
      powerManagement.enable = false;
      powerManagement.finegrained = false;
      open = false;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.production;
    };

    services.xserver.videoDrivers = [ "nvidia" ];
  };
}
