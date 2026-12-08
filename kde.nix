{ config, pkgs, ... }:

{

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    kate
  ];

  # KMail, Kontact, Merkuro and the rest of the PIM suite.
  programs.kde-pim.enable = false;

  environment.systemPackages = with pkgs; [
  papirus-icon-theme
  ];

}
