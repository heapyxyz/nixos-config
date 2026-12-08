{ flake-dir, hostname, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ff = "fastfetch";
      rb = "nixos-rebuild switch --flake ${flake-dir}#${hostname} --sudo";
      rbb = "nixos-rebuild boot --flake ${flake-dir}#${hostname} --sudo";
      rbs = "nixos-rebuild switch --flake ${flake-dir}#home-server --target-host "; # after space put host, eg. root@127.0.0.1
      cleanup = "sudo nix-collect-garbage -d";
      optimize = "nix-store --optimise";
      update = "cd ${flake-dir}; nix flake update; cd -";
      nsp = "nix-shell --command zsh -p ";
      nd = "nix develop -c zsh";
      ls = "eza ";
      tree = "eza --tree ";
      pall = "for d in *(/); do [ -d \"$d/.git\" ]; echo \"Pulling: $d\"; git -C \"$d\" pull; done";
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
