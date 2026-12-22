{ desktop, pkgs, ... }:

{
  programs.zyme = {
    enable = true;
    extraPackages = with pkgs; [ apple-cursor ];
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
    extraEnv = {
      XCURSOR_THEME = desktop.cursor-theme;
      XCURSOR_SIZE = "24";
      XCURSOR_PATH = "/usr/share/icons";
    };
  };
}
