{
  pkgs,
  username,
  hostname,
  ...
}:

{
  users = {
    users.${username} = {
      shell = pkgs.zsh;
      isNormalUser = true;
      description = username;
      extraGroups = [
        "networkmanager"
        "wheel"
        "libvirtd" # virtualisation group
      ];

      # enable lingering on home server so docker daemon starts at boot
      linger = hostname == "home-server";
    };

    defaultUserShell = pkgs.zsh;
  };
}
