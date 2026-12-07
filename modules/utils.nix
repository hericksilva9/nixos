{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    fastfetch
    libreoffice-qt
    webapp-manager
  ];
}
