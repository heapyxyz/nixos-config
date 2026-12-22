{ pkgs, ... }:

{
  programs.zyme = {
    enable = true;
    extraPackages = with pkgs; [ apple-cursor ];
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
  };
}
