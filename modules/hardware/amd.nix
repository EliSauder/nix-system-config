{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
let
  hyprlandPkgs = inputs.hyprland.inputs.nixpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  options.hw.amdgpu.enable = lib.mkEnableOption "an AMD graphics card";

  config = lib.mkIf config.hw.amdgpu.enable {
    boot.initrd.kernelModules = [ "amdgpu" ];

    services.xserver.enable = true;
    services.xserver.videoDrivers = [ "amdgpu" ];

    environment.systemPackages = [ pkgs.clinfo ];

    systemd.tmpfiles.rules = [
      "L+    /opt/rocm/hip   -    -    -     -    ${pkgs.rocmPackages.clr}"
    ];

    hardware.graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = [ pkgs.rocmPackages.clr.icd ];
      # Hyprland is built against its own nixpkgs' Mesa
      package = hyprlandPkgs.mesa;
      package32 = hyprlandPkgs.pkgsi686Linux.mesa;
    };
  };
}
