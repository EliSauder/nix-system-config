{
  config,
  lib,
  pkgs,
  distro,
  ...
}:
let
  cfg = config.prog.firefox;
in
{
  options.prog.firefox.enable = lib.mkEnableOption "Firefox";

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      { environment.systemPackages = [ pkgs.firefox ]; }
      (lib.optionalAttrs (distro == "nixos") {
        programs.firefox = {
          enable = true;
          preferences = {
            "widget.use-xdg-desktop-portal.file-picker" = 1;
          };
          policies = {
            DisableTelemetry = true;
            DisableFirefoxStudies = true;
            DontCheckDefaultBrowser = true;
            DisablePocket = true;
            SearchBar = "unified";
            Preferences =
              let
                locked = value: {
                  Value = value;
                  Status = "locked";
                };
              in
              {
                "extensions.pocket.enabled" = locked false;
                "browser.newtabpage.pinned" = locked "";
                "browser.topsites.contile.enable" = locked false;
                "browser.newtabpage.activity-stream.showSponsored" = locked false;
                "browser.newtabpage.activity-stream.system.showSponsored" = locked false;
                "browser.newtabpage.activity-stream.showSponsoredTopSites" = locked false;
              };
          };
        };
      })
    ]
  );
}
