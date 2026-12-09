{ ... }:

{
  imports = [
    ./services

    ./sops.nix
    ./users.nix

    ../shared
  ];
}
