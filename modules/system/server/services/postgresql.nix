{ config, lib, ... }:

{
  services.postgresql = {
    enable = true;
    enableTCPIP = true;
    port = 5432;
    checkConfig = false;
    settings.hba_file = lib.mkForce config.sops.secrets.postgresql-authentication.path;
  };

  networking.firewall.interfaces."CloudflareWARP".allowedTCPPorts = [ 5432 ];
  sops.secrets.postgresql-authentication.owner = "postgres";
}
