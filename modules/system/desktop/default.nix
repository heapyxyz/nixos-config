{ ... }:

{
  imports = [
    ./fonts.nix
    ./gnome.nix
    ./overlays.nix
    ./programs
    ./system.nix
    ./virtualisation.nix

    ../shared
  ];
}
