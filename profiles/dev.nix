{ primaryUser, ... }:

{
  imports = [
    ../modules/virtualisation/libvirt.nix
  ];

  home-manager.users.${primaryUser}.imports = [
    ../home/dev
  ];
}
