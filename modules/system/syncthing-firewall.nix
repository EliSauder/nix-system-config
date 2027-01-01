# Lets other devices reach a Syncthing that a user runs. Syncthing itself is
# installed by that user, from their dotfiles.
{
  config,
  lib,
  isDarwin,
  isLinux,
  ...
}:
let
  cfg = config.sys.syncthingFirewall;
in
{
  options.sys.syncthingFirewall.enable = lib.mkEnableOption "connections to a user's own Syncthing";

  config = lib.mkIf cfg.enable (
    lib.optionalAttrs isLinux {
      networking.firewall = {
        allowedTCPPorts = [ 22000 ];
        allowedUDPPorts = [
          22000 # transfers over QUIC
          21027 # finding devices on the local network
        ];
      };
    }
    // lib.optionalAttrs isDarwin {
      # macOS allows programs, not ports, and Nix gives each version of Syncthing
      # its own path: rebuild the system after Syncthing was updated. Only a
      # Syncthing from the Nix store is allowed, as the user can change the link.
      system.activationScripts.postActivation.text = ''
        firewall=/usr/libexec/ApplicationFirewall/socketfilterfw
        link=${lib.escapeShellArg "/Users/${config.modules.username}/.nix-profile/bin/syncthing"}
        syncthing=$(/usr/bin/readlink -f "$link" || true)
        case "$syncthing" in
          /nix/store/*-syncthing-*/bin/syncthing)
            echo "allowing Syncthing through the firewall..." >&2
            "$firewall" --add "$syncthing" >/dev/null || true
            "$firewall" --unblockapp "$syncthing" >/dev/null || true
            ;;
        esac
      '';
    }
  );
}
