{
  description = "Home Manager configuration of VenomRo666";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    systems.url = "github:nix-systems/default";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      systems,
      ...
    }:
    let
      lib = nixpkgs.lib // home-manager.lib;
      forEachSystem = f: lib.genAttrs (import systems) (system: f pkgsFor.${system});
      pkgsFor = lib.genAttrs (import systems) (
        system:
        import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        }
      );
    in
    {
      homeConfigurations = {
        rodri = lib.homeManagerConfiguration {
          pkgs = pkgsFor.x86_64-linux;
          modules = [ ./home/linux.nix ];
        };
        "rodri@STRIX" = lib.homeManagerConfiguration {
          pkgs = pkgsFor.x86_64-linux;
          modules = [ ./home/wsl.nix ];
        };
        "rodri@X670E" = lib.homeManagerConfiguration {
          pkgs = pkgsFor.x86_64-linux;
          modules = [ ./home/wsl.nix ];
        };
      };
      devShells = forEachSystem (pkgs: import ./shell.nix { inherit pkgs; });
      # flake check does not validate homeConfigurations unless exposed as checks.
      checks = forEachSystem (
        pkgs:
        lib.mapAttrs (_: home: home.activationPackage) (
          lib.filterAttrs (
            _: home: home.pkgs.stdenv.hostPlatform.system == pkgs.stdenv.hostPlatform.system
          ) self.homeConfigurations
        )
      );
    };
}
