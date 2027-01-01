{ ... }:

{
  networking.hostName = "lab-rat";
  networking.networkmanager.wifi.powersave = false;

  nix.settings.trusted-users = [
    "root"
    "xbscure"
  ];

  imports = [
    ./hardware-configuration.nix
    ./boot.nix

    ../../profiles/common.nix
    ../../profiles/laptop.nix
    ../../profiles/office.nix

    ../../modules/core
    ../../modules/proxy.nix

    ../../modules/graphics/niri.nix
    ../../modules/graphics/fonts.nix
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
