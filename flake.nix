{
  description = "Norton's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix

        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          # Back up any pre-existing dotfile Home Manager wants to manage
          # (e.g. the ~/.gitconfig created manually) to <file>.backup
          # instead of failing the activation.
          home-manager.backupFileExtension = "backup";
          home-manager.users.norton = import ./home.nix;
        }
      ];
    };
  };
}
