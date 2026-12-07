{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    webapp-manager.url = "github:hericksilva9/webapp-manager/nix-flake-kde";
  };

  outputs = inputs: {
    nixosConfigurations.nixos = inputs.nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
        { nixpkgs.overlays = [ inputs.webapp-manager.overlays.default ]; }
      ];
    };

  };
}
