# Every machine, whatever its uses.
{
  config,
  lib,
  isLinux,
  ...
}:
let
  cfg = config.module.general;
in
{
  imports = [
    (if isLinux then ./general-linux.nix else ./general-darwin.nix)
  ];

  options.module.general.enable = lib.mkEnableOption "what every machine has";

  config = lib.mkIf cfg.enable {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    nix.gc.automatic = true;

    prog = {
      systembuild.enable = true;
      # Editors
      vim.enable = true;
      neovim.enable = true;
      nano.enable = true;
      # Utilities
      wget.enable = true;
      curl.enable = true;
      git.enable = true;
      tree.enable = true;
      openssl.enable = true;
      openssh.enable = true;
      unzip.enable = true;
      zip.enable = true;
      p7zip.enable = true;
      python.enable = true;
      # Terminal
      fish.enable = true;
      tmux.enable = true;
    };

    programs.zsh.enable = true;
    programs.gnupg.agent = {
      enable = true;
      enableSSHSupport = false;
    };
  };
}
