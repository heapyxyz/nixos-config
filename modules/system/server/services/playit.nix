{ config, username, ... }:

{
  services.playit = {
    enable = true;
    secretPath = config.sops.secrets.playit-secret.path;
  };

  sops.secrets.playit-secret.owner = username;
}
