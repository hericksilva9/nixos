{ ... }:

{
  # Dolphin with full text and PDF previews in the Information Panel (F11).
  # The PDF preview embeds Okular's viewer, so it shows only where Okular is installed.
  nixpkgs.overlays = [
    (final: prev: {
      kdePackages = prev.kdePackages.overrideScope (kfinal: kprev: {
        dolphin = kprev.dolphin.overrideAttrs (old: {
          patches = (old.patches or [ ]) ++ [
            ./text-preview.patch
            ./pdf-preview.patch
          ];
          buildInputs = (old.buildInputs or [ ]) ++ [
            kfinal.ktexteditor
            kfinal.poppler
          ];
        });
      });
    })
  ];
}
