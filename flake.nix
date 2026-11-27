{
  description = "Personal NixOS and home manager setup";
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Noctalia doesn't recommend adding inputs.nixpkgs.follows for cache hit
    umbriel.url = "github:noctalia-dev/umbriel";

    # Dux suite git setup
    dms = {
      url = "github:duxlabs-dev/dux-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dfiles = {
      url = "github:duxlabs-dev/dux-files";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, nixpkgs, home-manager, ... }: {
    nixosConfigurations.Adsani-NixOS = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./hosts/Adsani-NixOS
        home-manager.nixosModules.home-manager {
          home-manager = {
            extraSpecialArgs = { inherit inputs; };
            useGlobalPkgs = true;
            useUserPackages = true;
            users.adsani = import ./home/nixos.nix;
            backupFileExtension = "backup";
          };
        }
      ];
      specialArgs = {
        inherit inputs;
      };
    };

    homeConfigurations."adsani@Adsani-Fedora" = home-manager.lib.homeManagerConfiguration {
      pkgs = import nixpkgs {
        system = "x86_64-linux";
      };
      extraSpecialArgs = {
        inherit inputs;
      };
      modules = [
        ./home/fedora.nix
      ];
    };
  };
}
