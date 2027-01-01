{
  config,
  lib,
  pkgs,
  isDarwin,
  isLinux,
  ...
}:
let
  cfg = config.prog.firefox;
in
{
  options.prog.firefox.enable = lib.mkEnableOption "Firefox";

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      # 1Password only talks to a browser with its vendor's signature. Nix has to
      # wrap Firefox, which breaks that signature, so Macs use Mozilla's own build.
      # Taking this cask out again makes Homebrew's "zap" cleanup delete the
      # Firefox profiles too.
      (lib.optionalAttrs isDarwin { homebrew.casks = [ "firefox" ]; })
      (lib.optionalAttrs isLinux {
        environment.systemPackages = [ pkgs.firefox ];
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
