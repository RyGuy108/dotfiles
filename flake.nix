{
  description = "Ryan's development environment (existing Homebrew and dotfiles remain in place)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/7687e73ff4391c39d61e37f5628756e47bfb0cdf";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/594c680c429be020d7130cc2b17d43c4760d17c7";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/84b10ba48b25ae0e8a87867684e5f025f550db58";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nix-darwin, home-manager, ... }:
    let
      username = "ryanshankar";
    in {
      darwinConfigurations.macbook = nix-darwin.lib.darwinSystem {
        system = "aarch64-darwin";
        specialArgs = { inherit self username; };
        modules = [
          ./hosts/macbook/default.nix
          home-manager.darwinModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            # Keep any pre-existing files rather than replacing them silently
            # when Home Manager first takes ownership of these paths.
            home-manager.backupFileExtension = "before-home-manager";
            home-manager.extraSpecialArgs = {
              inherit self username;
              homeDirectory = "/Users/${username}";
            };
            home-manager.users.${username} = import ./nix/home.nix;
          }
        ];
      };
      homeConfigurations.linux = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        extraSpecialArgs = {
          inherit self username;
          homeDirectory = "/home/${username}";
        };
        modules = [ ./hosts/linux/default.nix ];
      };
    };
}
