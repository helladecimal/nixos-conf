{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";

    helium = {
      url = "github:schembriaiden/helium-browser-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs"; 
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, niri, noctalia, ... }@inputs: {
    nixosConfigurations.flaketop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };

      modules = [ 
        ./configuration.nix 

	home-manager.nixosModules.home-manager

	{
	  home-manager.useUserPackages = true;
	  home-manager.useGlobalPkgs = true;
	  home-manager.backupFileExtension = "backup";
          home-manager.extraSpecialArgs = { inherit inputs; };
	  home-manager.users.hecka = import ./home.nix;

	  home-manager.sharedModules = [
	    niri.homeModules.niri
	    noctalia.homeModules.default
	  ];
	}
      ];
    };
  };
}
