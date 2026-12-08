{ ... }:

{
  imports = [
    ./immich.nix
    ./playit.nix
    ./sops.nix
    ./ssh.nix
    ./users.nix

    ../shared
  ];
}
