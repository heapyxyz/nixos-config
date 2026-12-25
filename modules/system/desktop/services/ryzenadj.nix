{ hostname, ... }:

{
  services.ryzenadj = {
    enable = hostname == "laptop";
    ac = {
      fastLimit = 25000;
      slowLimit = 14000;
      tctlTemp = 85;
      apuSkinTemp = 46;
      skinTempLimit = 13000;
    };
    battery = {
      fastLimit = 18000;
      slowLimit = 12000;
      tctlTemp = 85;
      apuSkinTemp = 43;
      skinTempLimit = 10000;
    };
  };
}
