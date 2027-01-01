{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    happ-nix.url = "github:DaHL-gh/happ-nix";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      primaryUser = "xbscure";
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };

      mkHost =
        hostName:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit pkgs-unstable inputs primaryUser; };
          modules = [
            ./hosts/${hostName}/configuration.nix
            inputs.happ-nix.nixosModules.default
          ];
        };
    in
    {
      nixosConfigurations = {
        nomad = mkHost "nomad";
        lab-rat = mkHost "lab-rat";
      };
    };
}
