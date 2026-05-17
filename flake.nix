{
  description = "Glen's multi-platform dotfiles (NixOS + nix-darwin)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nix-darwin = {
      url = "github:LnL7/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nix-darwin, home-manager, ... }: {
    # macOS: managed with nix-darwin
    # Apply with: darwin-rebuild switch --flake .#californiawonder
    darwinConfigurations."californiawonder" = nix-darwin.lib.darwinSystem {
      system = "aarch64-darwin";
      modules = [
        ./hosts/darwin/californiawonder
        home-manager.darwinModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { isDarwin = true; };
          home-manager.users.officeglen = import ./home;
        }
      ];
    };

    # NixOS: generic config — rename "newhost" to your hostname in nixosConfigurations
    # and provide a hardware-configuration.nix alongside hosts/nixos/default.nix.
    # Apply with: nixos-rebuild switch --flake .#newhost
    nixosConfigurations."newhost" = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./hosts/nixos
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { isDarwin = false; };
          home-manager.users.glen = import ./home;
        }
      ];
    };
  };
}
