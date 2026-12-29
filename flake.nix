{
  description = "Norton's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Provides an up-to-date mcp-nixos via its own overlay (ships its own
    # FastMCP stack, so it builds on unstable and talks to the current
    # search.nixos.org backend).
    mcp-nixos = {
      url = "github:utensils/mcp-nixos";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs:
    let
      system = "x86_64-linux";
    in
    {
      # System configuration. Build & activate with:
      #   sudo nixos-rebuild switch --flake .
      nixosConfigurations.archie = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = [ ./hosts/archie ];
      };

      # Standalone Home Manager (user environment). No sudo needed:
      #   home-manager switch --flake .
      homeConfigurations."norton" = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
        modules = [ ./home ];
      };
    };
}
