{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    fastfetch
    bat
    libreoffice-qt
    webapp-manager
  ];
}
