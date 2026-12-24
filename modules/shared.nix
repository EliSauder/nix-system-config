{
  config,
  lib,
  pkgs,
  options,
  ...
}:
{
  imports = [
    ./sys-packages.nix
    ./environmentVariables.nix
    ./1password.nix
    ./firefox.nix
    ./winbox.nix
    ./steam.nix
    ./discord.nix
    ./libreoffice.nix
    ./inkscape.nix
    ./obs-studio.nix
    ./tor-browser.nix
  ];

  prog.onepassword.enable = true;
  prog.firefox.enable = true;
  prog.winbox.enable = true;

  prog.steam.enable = true;
  prog.discord.enable = true;
  prog.libreoffice.enable = true;
  prog.inkscape.enable = true;
  prog.obs-studio.enable = true;
  prog.tor-browser.enable = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = false;
  };

  services.syncthing.enable = true;
  services.syncthing.openDefaultPorts = true;

  nix.gc.automatic = true;

  # shells
  programs.zsh.enable = true;
  programs.fish.enable = true;
  programs.tmux.enable = true;

  services.thermald.enable = true;
  powerManagement.enable = true;

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "1password"
      "1password-cli"
      "steam"
      "steam-unwrapped"
      "discord"
      "winbox"
    ];
}
