{ primaryUser, ... }:

{
  imports = [
    ../modules/virtualisation/libvirt.nix
    ../modules/virtualisation/docker.nix
  ];

  home-manager.users.${primaryUser}.imports = [
    ../home/dev
  ];
}
