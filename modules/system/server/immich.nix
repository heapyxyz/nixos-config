{
  # TODO: add hardware accelerated video transcoding
  # https://wiki.nixos.org/wiki/Immich
  services.immich = {
    enable = true;
    host = "0.0.0.0";
    port = 2283;
    openFirewall = true;
    mediaLocation = "/var/lib/immich";
  };
}
