{ ... }:

{
  imports = [
    ./programs
    ./services

    ./boot.nix
    ./locale.nix
    ./networking.nix
    ./system.nix
    ./users.nix
    ./virtualisation.nix
  ];
}
