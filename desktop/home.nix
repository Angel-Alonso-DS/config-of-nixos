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
    enable = true;
    iconTheme = "Reversal-black-dark";
    settings = { version = 1; };
  };

  home.packages = with pkgs; [
    swappy
    dbeaver-bin
    mongodb-atlas-cli
  ];
}
