{
  description = "Lloyd's NixOS Flake";
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    catppuccin.url = "github:catppuccin/nix";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
  };

  outputs = { self, nixpkgs, home-manager, catppuccin, nix-flatpak, ... }: {
    nixosConfigurations.commander-lockhart = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.eljay = import ./home.nix;
            backupFileExtension = "backup";
          };
        }
        catppuccin.nixosModules.catppuccin
        nix-flatpak.nixosModules.nix-flatpak
      ];
    };
  };
}
