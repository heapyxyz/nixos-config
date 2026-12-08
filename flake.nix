{
  description = "NixOS config flake";

  nixConfig = {
    extra-substituters = [ "https://playit-nixos-module.cachix.org" ];
    extra-trusted-public-keys = [
      "playit-nixos-module.cachix.org-1:22hBXWXBbd/7o1cOnh+p0hpFUVk9lPdRLX3p5YSfRz4="
    ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-additional = {
      url = "github:heapyxyz/nix-additional";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    playit-nixos-module.url = "github:pedorich-n/playit-nixos-module";
  };

  outputs =
    { nixpkgs, ... }@inputs:
    let
      flake-dir = "/etc/nixos";
      username = "heapy";

      desktop = {
        background = "golden-dark.png"; # stored in ./modules/home/backgrounds/
        cursor-theme = "macOS";
        gtk-theme = "Adwaita-dark";
        icon-theme = "MacTahoe-dark";
        mouse-speed = -0.5;
      };

      mkHost =
        hostname:
        nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit
              inputs
              flake-dir
              username
              hostname
              desktop
              ;
          };

          modules = [
            (./hosts + "/${hostname}/configuration.nix")
            inputs.home-manager.nixosModules.default
            inputs.nix-additional.nixosModules.default
            inputs.sops-nix.nixosModules.default
            inputs.playit-nixos-module.nixosModules.default
          ];
        };
    in
    {
      nixosConfigurations = {
        laptop = mkHost "laptop";
        pc = mkHost "pc";
        home-server = mkHost "home-server";
      };
    };
}
