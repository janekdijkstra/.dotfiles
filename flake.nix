{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Uses its own nixpkgs: it needs Go >= 1.27.3, newer than our pinned one.
    dms.url = "github:duxlabs-dev/dux-shell/v2.2.1";
  };

  outputs = { self, nixpkgs, ... }@inputs: {
    nixosConfigurations.homeWorkstation = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs;};
      modules = [
        ./hosts/home-workstation/configuration.nix
        inputs.home-manager.nixosModules.default
      ];
    };

    nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs;};
      modules = [
        ./hosts/laptop/configuration.nix
        inputs.home-manager.nixosModules.default
      ];
    };
  };
}
