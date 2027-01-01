{ pkgs, pkgs-unstable, primaryUser, ... }:

{
  imports = [
    ./ansible.nix
    ./nix.nix
    ./python.nix
  ];

  home-manager.users.${primaryUser} = {
    home.packages = [
      pkgs.gh
      pkgs-unstable.codex
    ];
  };
}
