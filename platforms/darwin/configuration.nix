# What every Mac starts from.
{
  config,
  inputs,
  uses,
  username,
  ...
}:
{
  imports = [
    inputs.nix-homebrew.darwinModules.nix-homebrew
    ../../modules
    ../../users/esauder.nix
  ];

  modules = {
    enable = true;
    inherit uses username;
  };

  # Set Git commit hash for darwin-version.
  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

  nix-homebrew = {
    enable = true;
    enableRosetta = true;
    user = username;
    taps = {
      "homebrew/homebrew-core" = inputs.homebrew-core;
      "homebrew/homebrew-cask" = inputs.homebrew-cask;
      "aspect-build/aspect" = inputs.aspect;
      "finnvoor/tools" = inputs.fx-upscale;
    };
    mutableTaps = false;
  };

  homebrew = {
    enable = true;
    # nix-homebrew's taps, so that the cleanup below doesn't remove them
    taps = builtins.attrNames config.nix-homebrew.taps;
    caskArgs.require_sha = true;
    global = {
      autoUpdate = false;
      brewfile = false;
    };
    onActivation = {
      autoUpdate = false;
      upgrade = true;
      # removes every cask and formula this configuration doesn't list
      cleanup = "zap";
    };
  };
}
