{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.module.desktop.enable {
    ui.hyprland.enable = true;
    ui.greetd.enable = true;
    ui.portal.enable = true;

    svc.pipewire.enable = true;
    svc.bluetooth.enable = true;
    svc.keyring.enable = true;
    svc.tzupdate.enable = true;

    prog.onepassword.enable = true;
    programs.dconf.enable = true;
    services.gnome.gnome-browser-connector.enable = true;

    sys.networking = {
      manager = "networkmanager";
      allowPing = true;
    };

    powerManagement.enable = true;
    services.thermald.enable = true;

    i18n.supportedLocales = [
      "en_US.UTF-8/UTF-8"
      "ja_JP.UTF-8/UTF-8"
    ];

    environment.sessionVariables.MOZ_USE_XINPUT2 = "1";

    environment.systemPackages = with pkgs; [
      toybox # unix command line utilities
      mpv
      vlc
      pavucontrol
      qpwgraph
      libdrm
    ];
  };
}
