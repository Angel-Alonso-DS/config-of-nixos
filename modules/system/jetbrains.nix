# jetbrains.nix
{ config, pkgs, lib, ... }:
{
  environment.systemPackages = [
    # nixpkgs 26.11 lo renombra a intellij-idea, que no existe en 26.05.
    (pkgs.intellij-idea or pkgs.jetbrains.idea)
    pkgs.scenebuilder
  ];

  programs.nix-ld.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
