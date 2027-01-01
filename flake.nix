{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
  };

  outputs = { self, nixpkgs, nix-flatpak, ...}: {
    nixosConfigurations = {
      tifa-lockhart = nixpkgs.lib.nixosSystem {
        modules = [
          ./tifa-lockhart/configuration.nix
          nix-flatpak.nixosModules.nix-flatpak
        ];
      };
    };
  };
}
