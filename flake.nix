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

    # Formatter + `nix flake check` formatting check (nixfmt via treefmt).
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      treefmt-nix,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      treefmtEval = treefmt-nix.lib.evalModule pkgs {
        projectRootFile = "flake.nix";
        programs.nixfmt.enable = true;
      };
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

      # `nix fmt` — format every .nix file with nixfmt.
      formatter.${system} = treefmtEval.config.build.wrapper;

      # `nix flake check` also runs this formatting check (in addition to
      # evaluating/building the configs above).
      checks.${system}.formatting = treefmtEval.config.build.check self;
    };
}
