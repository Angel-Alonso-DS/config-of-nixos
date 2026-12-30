{ config, pkgs, inputs, ... }:

{
  imports = [
    ../modules/home/kitty.nix
    ./modules/home/hyprland-loader.nix
    ./modules/home/waybar.nix
    ../modules/home/rofi.nix
    ../modules/home/notifications.nix
    ../modules/home/wallpaper.nix
    inputs.alkshell.homeManagerModules.default
  ];

  home.username = "alonso";
  home.homeDirectory = "/home/alonso";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
  programs.vinegar.enable = true;

  programs.alkshell = {
    enable = false;
    iconTheme = "Reversal-black-dark";
    settings = {
      version = 1;
      modules.menu.action      = { type = "exec"; argv = [ "rofi" "-show" "drun" ]; };
      modules.powermenu.action = { type = "exec"; argv = [ "lua" "/home/alonso/.config/waybar/scripts/power-menu.lua" ]; };
      modules.network.action   = { type = "exec"; argv = [ "lua" "/home/alonso/.config/waybar/scripts/network-menu.lua" ]; };
      modules.bluetooth.action = { type = "exec"; argv = [ "lua" "/home/alonso/.config/waybar/scripts/bluetooth-menu.lua" ]; };
      modules.monitor.action   = { type = "exec"; argv = [ "lua" "/home/alonso/.config/waybar/scripts/monitor-menu.lua" ]; };
      modules.usb.action       = { type = "exec"; argv = [ "lua" "/home/alonso/.config/waybar/scripts/usb-menu.lua" ]; };
      monitors."DP-1".modules  = {
        left = [ "workspaces" ];
        center = [ "window" ];
        right = [ "monitor" "usb" "fade-out" ];
      };
    };
  };

  home.packages = with pkgs; [
    swappy
    dbeaver-bin
    mongodb-atlas-cli
  ];
}
