{ pkgs, ... }:

{
  imports = [
    ./lapras-client.nix
    ./obs-studio.nix
    ./steam.nix
    ./zyme.nix
  ];

  environment = {
    systemPackages = with pkgs; [
      # apps
      brave-origin
      equibop
      dbgate
      ghostty
      ghidra-bin
      heroic
      pinta
      prismlauncher
      shotcut
      telegram-desktop
      termius
      unityhub
      vscode-fhs

      # coding
      clang-tools
      dotnet-sdk_10
      nodejs_26
      openjdk21
      pnpm
      pyright
      python314

      # nix stuff
      nixd
      nixfmt
      sops

      # other
      mangohud
      steam-run
    ];

    sessionVariables = {
      DOTNET_ROOT = "${pkgs.dotnet-sdk_10}/share/dotnet";
    };
  };

  programs.virt-manager.enable = true;
}
