# nix-system-config

System configurations for NixOS and macOS (nix-darwin), organised like the dotfiles: a machine lists what it is **used for**, and each use turns on programs and services.

## Machines and uses

`flake.nix` lists the machines. A machine's name is also its host name and its directory in `hosts/`.

| Use | What it is | Platforms |
|---|---|---|
| `general` | Shells, nix settings, command-line basics; on NixOS also boot, network and time. Every machine has it, unlisted | both |
| `desktop` | Graphical applications and fonts; on NixOS also Hyprland, sound, Bluetooth, NetworkManager | both |
| `personal` | Steam, Discord, OBS, Tor Browser; lets Syncthing (from the dotfiles) through the firewall | both |
| `development` | Compilers, debuggers, build tools, WinBox | both |
| `audio` | musnix, and what Windows plugins (vstenv, from the dotfiles) need from the system | NixOS |
| `server` | Headless: SSH with keys only, systemd-networkd, never sleeps. Not together with `desktop` | NixOS |
| `storage` | SAS/SATA disk tools | NixOS |

## Layout

| Path | What |
|---|---|
| `platforms/` | What every NixOS machine, or every Mac, starts from |
| `modules/default.nix` | Turns `uses` into `module.<use>.enable` |
| `modules/uses/` | One file per use; `-linux` and `-darwin` files hold a platform's part |
| `modules/programs/` | `prog.<name>.enable` |
| `modules/services/`, `system/`, `hardware/`, `ui/` | `svc.`, `sys.`, `hw.` and `ui.<name>.enable`; NixOS only, except some of `system/` (fonts, the firewall for Syncthing) |
| `hosts/<name>/` | Only what is particular to that machine |
| `users/` | Users |

Modules are always imported and do nothing until enabled. `isLinux` and `isDarwin` are module arguments: use them with `lib.optionalAttrs` for options only one platform has. `distro` (`nixos` or `darwin`) is one too, for the rare thing that depends on the distribution itself, such as the rebuild command. Join `lib.mkIf` sections with `lib.mkMerge`, never `//`, which silently drops one side. A module that needs an unfree package adds its name to `modules.unfree`.

## Rebuilding

`systembuild` rebuilds the machine it runs on from its own checkout and switches to it, as `homebuild` does for the dotfiles. It uses `/etc/nix-darwin` on a Mac and `/etc/nixos` on NixOS (`prog.systembuild.flakeDir` changes that), and passes extra arguments on.

A machine gets the command from its first rebuild with this configuration:

```
sudo darwin-rebuild switch --flake /private/etc/nix-darwin#lt-yard-boy
nixos-rebuild switch --sudo --flake /etc/nixos#<name>
```

## Adding a machine

1. Add it to `flake.nix` with its `uses`.
2. Create `hosts/<name>/configuration.nix` with its `system.stateVersion` and, on NixOS, `hardware-configuration.nix`.
