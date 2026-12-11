{ config, username, ... }:

{
  services.cloudflared = {
    enable = true;
    tunnels = {
      "b9b745dd-7ec5-4249-888d-ee06e5b47b5b" = {
        credentialsFile = "${config.sops.secrets.cloudflared-secret.path}";
        default = "http_status:404";
      };
    };
  };

  sops.secrets.cloudflared-secret.owner = username;
}
