{ pkgs, ... }:

{
  imports = [
    ./nix-ld.nix
    ./starship.nix
    ./zsh.nix
  ];

  # allow unfree packages
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    aria2
    btop
    eza
    fastfetch
    git
    gh
    rar
    screen
    unrar
    unzip
    wget
    zip
  ];
}
