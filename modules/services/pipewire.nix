{
  config,
  lib,
  pkgs,
  options,
  ...
}:
let
  cfg = config.svc.pipewire;
in
{
  options = {
    svc.pipewire.enable = lib.mkEnableOption "Enable pipewire";
  };
  config = lib.mkIf cfg.enable {
    services.avahi.enable = true;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      pulse.enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      jack.enable = true;
      wireplumber.enable = true;

      raopOpenFirewall = true;
      extraConfig.pipewire."10-airplay" = {
        "context.modules" = [
          {
            name = "libpipewire-module-raop-discover";
          }
        ];
      };

      # 96 kHz unless what is playing has another of these rates.
      #
      # A quantum is the number of samples handled at a time, so quantum / rate is
      # the latency. These are PipeWire's own defaults, which are meant for 48 kHz
      # (1024, at least 32, at most 2048: src/pipewire/settings.c), doubled because
      # the rate is. That keeps its latency: 21 ms, at least 0.7, at most 43.
      # PipeWire scales them when it switches to another rate.
      extraConfig.pipewire."92-sample-rates" = {
        "context.properties" = {
          "default.clock.rate" = 96000;
          "default.clock.allowed-rates" = [
            44100
            48000
            88200
            96000
            176400
            192000
          ];
          "default.clock.quantum" = 2048;
          "default.clock.min-quantum" = 64;
          "default.clock.max-quantum" = 4096;
        };
      };

      #extraConfig.pipewire-pulse."92-low-latency" = {
      #  "context.properties" = {
      #    name = "libpipewire-module-protocol-pulse";
      #  };
      #  "pulse.properties" = {
      #    "pulse.min.req" = "64/48000";
      #    "pulse.default.req" = "128/48000";
      #    "pulse.max.req" = "256/48000";
      #    "pulse.min.quantum" = "64/48000";
      #    "pulse.max.quantum" = "256/48000";
      #  };
      #  "stream.properties" = {
      #    "node.latency" = "64/48000";
      #    "resample.quality" = 1;
      #  };
      #};

      wireplumber.extraConfig.controlport = {
        "node.features.audio.control-port" = true;
      };

      wireplumber.extraConfig.bluetoothEnhancements = {
        "monitor.bluez.properties" = {
          "bluez5.enable-sbc-xq" = true;
          "bluez5.enable-msbc" = true;
          "bluez5.enable-hw-volume" = true;
          "bluez5.roles" = [
            "hsp_hs"
            "hsp_ag"
            "hfp_hf"
            "hfp_ag"
          ];
        };
      };
    };
  };
}
