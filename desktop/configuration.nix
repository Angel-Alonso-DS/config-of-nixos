{ config, lib, pkgs, inputs, ... }:

{
  imports = [
    ./common.nix
    ../modules/system/plasma.nix
    ./hyprland.nix
    # ./niri.nix
    ../modules/system/virtual-machine.nix
    ../modules/system/jetbrains.nix
    ./gaming.nix
    ./roblox-dev.nix
    ../modules/system/nix-editor.nix
  ];
  # hyprlock 0.9.7 transforma dos veces la captura de fondo en un monitor rotado
  # (DP-1). Arreglado río arriba en 69dc06a, incluido en 0.9.8: quitar este
  # parche cuando nixpkgs traiga esa versión.
  nixpkgs.overlays = [
    (final: prev: {
      hyprlock = prev.hyprlock.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [
          (final.fetchpatch {
            url = "https://github.com/hyprwm/hyprlock/commit/69dc06ac0e04c75a95b1ffdf71992bfb03663c3f.patch";
            hash = "sha256-8rv4kKGonK6L/h+sv2tiyWv0BvN/6sfUx/21I9txXlg=";
          })
        ];
      });
    })
  ];

  # Montaje automático de discos
  fileSystems = {
    # Disco de backup de Linux (ext4)
    "/mnt/linux_backup" = {
      device = "/dev/disk/by-uuid/62172066-3718-44d6-b60b-dff8bb02afa3";
      fsType = "ext4";
      options = [
        "rw"           # Lectura y escritura
        "noatime"      # Mejora rendimiento
        "nofail"       # No bloquear arranque si no está presente
      ];
    };

    # Disco de datos de Windows (NTFS)
    "/mnt/datos_windows" = {
      device = "/dev/disk/by-uuid/4660957060956787";
      fsType = "ntfs-3g";
      options = [
        "rw"
        "uid=1000"     # Reemplaza con tu UID (ejecuta `id -u`)
        "gid=100"      # Reemplaza con tu GID (ejecuta `id -g`)
        "umask=022"    # Permisos 755 para carpetas y 644 para archivos
        "nofail"
      ];
    };
  };
}
