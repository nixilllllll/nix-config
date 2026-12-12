{ primaryUser, ... }:

{
  imports = [
    ../modules/dev/virtualisation.nix
  ];

  home-manager.users.${primaryUser}.imports = [
    ../home/dev
  ];
}
