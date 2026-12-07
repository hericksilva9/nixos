{ ... }:

{
  # Dolphin with a full text preview in the Information Panel (F11).
  nixpkgs.overlays = [
    (final: prev: {
      kdePackages = prev.kdePackages.overrideScope (kfinal: kprev: {
        dolphin = kprev.dolphin.overrideAttrs (old: {
          patches = (old.patches or [ ]) ++ [ ./text-preview.patch ];
          buildInputs = (old.buildInputs or [ ]) ++ [ kfinal.ktexteditor ];
        });
      });
    })
  ];
}
