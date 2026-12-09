{ username, ... }:

let
  allowedKeys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBBG9A9lzQEa4+MTgX/5COOWhyg6p4jseq94OjJHWOy9 heapy@pc"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIbIZxXeW0VIGOHU5vnQSmll/po7XIBbvauvbIvFm0Tp heapy@laptop"
  ];
in
{
  # TODO: istg get rid off authenticating as root...
  users.users = {
    root.openssh.authorizedKeys.keys = allowedKeys;
    ${username}.openssh.authorizedKeys.keys = allowedKeys;
  };
}
