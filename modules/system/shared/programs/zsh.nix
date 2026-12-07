{ flake-dir, hostname, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ff = "fastfetch";
      rebuild = "nixos-rebuild switch --flake ${flake-dir}#${hostname} --sudo";
      rebuild-boot = "nixos-rebuild boot --flake ${flake-dir}#${hostname} --sudo";
      rebuild-server = "nixos-rebuild switch --flake ${flake-dir}#home-server --target-host "; # after space put host, eg. root@127.0.0.1
      cleanup = "sudo nix-collect-garbage -d";
      optimize = "nix-store --optimise";
      update = "cd ${flake-dir}; nix flake update; cd -";
      shell = "nix-shell --command zsh ";
      ls = "eza ";
      tree = "eza --tree ";
      pullall = "for d in *(/); do [ -d \"$d/.git\" ]; echo \"Pulling: $d\"; git -C \"$d\" pull; done";
    };

    ohMyZsh = {
      enable = true;
      plugins = [
        "git"
        "z"
      ];
    };

    histSize = 10000;
    histFile = "$HOME/.zsh_history";
  };
}
