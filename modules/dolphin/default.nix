{ ... }:

{
  # Dolphin with full text, PDF, office document and archive previews in the Information Panel (F11).
  # The PDF preview embeds Okular's viewer, so it shows only where Okular is installed.
  # Office documents are exported to PDF by the LibreOffice found in PATH, at runtime;
  # only its LibreOfficeKit headers are needed to build.
  nixpkgs.overlays = [
    (final: prev: {
      kdePackages = prev.kdePackages.overrideScope (kfinal: kprev: {
        dolphin = kprev.dolphin.overrideAttrs (old: {
          patches = (old.patches or [ ]) ++ [
            ./text-preview.patch
            ./pdf-preview.patch
            ./office-preview.patch
            ./sheet-preview.patch
            ./archive-preview.patch
          ];
          buildInputs = (old.buildInputs or [ ]) ++ [
            kfinal.ktexteditor
            kfinal.poppler
            final.qpdf
            final.libarchive
          ];
          # A flag rather than a build input, which the wrapper would put in
          # XDG_DATA_DIRS and so keep LibreOffice in Dolphin's closure.
          cmakeFlags = (old.cmakeFlags or [ ]) ++ [
            "-DLIBREOFFICEKIT_INCLUDE_DIR=${final.libreoffice-qt.unwrapped}/include"
          ];
        });
      });
    })
  ];
}
