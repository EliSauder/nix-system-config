{
  imports = [
    ./hardware-configuration.nix
  ];

  hw.amdgpu.enable = true;

  # Original NixInstalled Version (DO NOT CHANGE)
  system.stateVersion = "25.05"; # Did you read the comment?
}
