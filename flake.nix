{
  description = "My system configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    catppuccin = {
        url = "github:catppuccin/nix/release-25.11";
        inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, catppuccin,  ... } @ inputs: 
    let
      system = "x86_64-linux";
    in {
    nixosConfigurations.halzyonnn-pc = nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [
        catppuccin.nixosModules.catppuccin
        ./configuration.nix
        home-manager.nixosModules.default
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            extraSpecialArgs = { inherit inputs; };
            users.halzyonnn = {
              imports = [  
                ./home.nix
                catppuccin.homeModules.catppuccin
              ];
            };
          };
        }
      ];
    };
  };
}
