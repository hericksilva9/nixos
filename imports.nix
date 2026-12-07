{ config, pkgs, ... }:

{
  imports =
    [
      ./browser.nix
      ./drivers.nix
      ./development.nix
      ./kde.nix
      ./modules/multimedia.nix
      ./modules/utils.nix
      ./modules/dolphin
    ];
}
