# Every machine, whatever its uses.
{
  config,
  lib,
  pkgs,
  distro,
  ...
}:
let
  cfg = config.module.general;
in
{
  imports = lib.optional (distro == "nixos") ./general-linux.nix;

  options.module.general.enable = lib.mkEnableOption "what every machine has";

  config = lib.mkIf cfg.enable {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    nix.gc.automatic = true;

    prog.systembuild.enable = true;

    programs.zsh.enable = true;
    programs.fish.enable = true;
    programs.tmux.enable = true;
    programs.gnupg.agent = {
      enable = true;
      enableSSHSupport = false;
    };

    environment.systemPackages = with pkgs; [
      # Editors
      vim
      neovim
      nano
      # Utilities
      wget
      curl
      git
      tree
      openssl
      openssh
      unzip
      zip
      p7zip
      python3
      # Terminal
      fish
      tmux
    ];
  };
}
