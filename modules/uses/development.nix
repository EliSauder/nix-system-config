# Compilers, debuggers and build tools. Per-user development tools are in
# the dotfiles.
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.module.development;
in
{
  options.module.development.enable = lib.mkEnableOption "development tools";

  config = lib.mkIf cfg.enable {
    prog.winbox.enable = true;

    environment.systemPackages = with pkgs; [
      gdb
      glib
      clang
      lldb
      cmake
      gnumake
      ninja
      jdk
    ];
  };
}
