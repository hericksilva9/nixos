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

  # Spectacle OCR: nixpkgs builds it with Tesseract but no language data by default.
  nixpkgs.overlays = [
    (final: prev: {
      kdePackages = prev.kdePackages.overrideScope (kfinal: kprev: {
        spectacle = kprev.spectacle.override {
          tesseractLanguages = [ "por" "eng" ];
        };
      });
    })
  ];

  environment.systemPackages = with pkgs; [
  papirus-icon-theme
  ];

}
