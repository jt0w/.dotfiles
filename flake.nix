{
  description = "My NixOs Config";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    nur.url = "github:nix-community/NUR";
    home-manager.url = "github:nix-community/home-manager/master";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    stylix.url = "github:nix-community/stylix";
    sops-nix.url = "github:Mic92/sops-nix";

    kix = {
      url = "github:jt0w/kix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    neovim-config.url = "github:jt0w/.nvim";
    emacs-config.url = "github:jt0w/.emacs";

    musnix = {
      url = "github:musnix/musnix";
    };

    arkenfox = {
      url = "github:dwarfmaster/arkenfox-nixos";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {
    nixpkgs,
    home-manager,
    stylix,
    ...
  }: let
    system = builtins.currentSystem;
    lib = nixpkgs.lib;
    pkgs = nixpkgs.legacyPackages.${system};
    flake-dir = ./.;
    user = "lukas";
    systems = lib.mapAttrsToList (name: type:
      if type == "directory"
      then name
      else null) (lib.readDir ./systems);
  in {
    nixosConfigurations = builtins.listToAttrs (
      map (system: {
        name = system;
        value = lib.nixosSystem {
          specialArgs = {
            inherit inputs;
            inherit flake-dir;
            inherit user;
          };
          modules = [
            {config.networking.hostName = system;}
            (./systems + "/${system}/configuration.nix")
            (./systems + "/${system}/hardware-configuration.nix")

            stylix.nixosModules.stylix
            inputs.musnix.nixosModules.musnix

            ./modules/nixos
            ./modules/shared

            inputs.home-manager.nixosModules.home-manager
            {
              home-manager = {
                extraSpecialArgs = {
                  private = import ./private.nix;
                  inherit inputs;
                  inherit flake-dir;
                  inherit user;
                };
                users.${user}.imports = [
                  inputs.stylix.homeModules.stylix
                  inputs.arkenfox.hmModules.arkenfox
                  inputs.sops-nix.homeManagerModules.sops
                  inputs.nur.modules.homeManager.default
                  ./modules/hm
                  ./modules/shared
                  (./systems + "/${system}/home.nix")
                ];
              };
            }
          ];
        };
      })
      systems
    );
  };
}
