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
    dux-shell = {
      url = "github:duxlabs-dev/dux-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dfiles = {
      url = "github:duxlabs-dev/dux-files";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # This is the mpv config I use
    material-osc = {
      url = "github:brahmkshatriya/material-osc/";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hermes-agent.url = "git+https://github.com/NousResearch/hermes-agent?ref=refs/pull/39965/head";
  };

  outputs = inputs@{ self, nixpkgs, home-manager, hermes-agent, ... }:

  let
    settings = import ./settings.nix;
  in

  {
    nixosConfigurations.${settings.hostname} = nixpkgs.lib.nixosSystem {
      system = settings.system;
      modules = [
        # Overlays for material-osc mpv
        ({ ... }:
          {
            nixpkgs.overlays = [
              inputs.material-osc.overlays.default
            ];
          }
        )
        hermes-agent.nixosModules.default
        ./hosts/Adsani-NixOS
        home-manager.nixosModules.home-manager {
          home-manager = {
            extraSpecialArgs = { inherit inputs settings; };
            useGlobalPkgs = true;
            useUserPackages = true;
            users.${settings.username} = import ./home-manager;
            backupFileExtension = "backup";
          };
        }
      ];
      specialArgs = {
        inherit inputs;
        inherit settings;
      };
    };

    homeConfigurations."adsani@Adsani-Fedora" = home-manager.lib.homeManagerConfiguration {
      pkgs = import nixpkgs {
        system = settings.system;
      };
      extraSpecialArgs = {
        inherit inputs;
        inherit settings;
      };
      modules = [
        ./home/fedora.nix
      ];
    };
  };
}
