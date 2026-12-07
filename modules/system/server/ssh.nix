{ username, ... }:

{
  services.openssh = {
    enable = true;
    openFirewall = true;

    # TODO: istg get rid off authenticating as root...
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "prohibit-password";
      AllowUsers = [
        "root"
        username
      ];
      # MaxAuthTries = 3;
      # PerSourcePenalties = "crash:3600s authfail:3600s max:86400s";
    };
  };
}
