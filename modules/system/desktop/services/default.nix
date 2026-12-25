{ hostname, ... }:

{
  imports = [ ./ryzenadj.nix ];

  services.hp-charge-limit-rs.enable = hostname == "laptop";
  services.lact.enable = true;
}
