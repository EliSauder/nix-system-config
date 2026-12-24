# What every Mac starts from.
{
  config,
  inputs,
  lib,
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
    # Homebrew only finds a tap whose folder is named homebrew-<tap>
    taps = {
      "homebrew/homebrew-core" = inputs.homebrew-core;
      "homebrew/homebrew-cask" = inputs.homebrew-cask;
      "aspect-build/homebrew-aspect" = inputs.aspect;
    };
    mutableTaps = false;
    # Homebrew ignores what other people's taps offer until it is trusted
    trust.formulae = [ "aspect-build/aspect/aspect" ];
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

  # Homebrew's post-install steps need this folder. nix-homebrew doesn't create
  # it, and Homebrew can't, because root owns the prefix. This runs after
  # nix-homebrew's setup (mkBefore) and before the bundle.
  system.activationScripts.homebrew.text = lib.mkOrder 750 ''
    /usr/bin/install -d -o ${username} -g admin -m 775 ${config.homebrew.prefix}/libexec
  '';
}
