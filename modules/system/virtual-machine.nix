{ config, pkgs, ... }:

let
  myUser = "alonso";
in
{
  programs.dconf.enable = true;
  programs.virt-manager.enable = true;

  users.users.${myUser}.extraGroups = [ "libvirtd" "kvm" ];

  virtualisation.libvirtd = {
    enable = true;

    qemu = {
      package = pkgs.qemu_kvm;
      swtpm.enable = true;
    };
  };

  virtualisation.spiceUSBRedirection.enable = true;

  environment.systemPackages = with pkgs; [
    virt-viewer
    spice
    spice-gtk
    spice-protocol
    virtio-win
    win-spice
  ];
}
