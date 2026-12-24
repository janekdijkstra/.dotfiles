{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    anycubic-slicer-next = {
      url = "git+https://git.mscloud.uk/martin/anycubic-slicer-next-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    claude-desktop = {
      url = "github:poeck/claude-desktop-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Uses its own nixpkgs: it needs Go >= 1.27.3, newer than our pinned one.
    dms.url = "github:duxlabs-dev/dux-shell/v2.2.1";

    dux-calendar = {
      url = "github:duxlabs-dev/dux-calendar/v2.2.1";
      inputs.nixpkgs.follows = "dms/nixpkgs";
    };

    dux-files = {
      url = "github:duxlabs-dev/dux-files/v2.2.1";
      inputs.nixpkgs.follows = "dms/nixpkgs";
    };

    dux-search = {
      url = "github:duxlabs-dev/dux-search/v2.2.1";
      inputs.nixpkgs.follows = "dms/nixpkgs";
    };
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
