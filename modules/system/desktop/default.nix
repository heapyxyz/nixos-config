{ ... }:

{
  imports = [
    ./programs
    ./services

    ./fonts.nix
    ./gnome.nix
    ./overlays.nix
    ./system.nix
    ./virtualisation.nix

    ../shared
  ];
}
