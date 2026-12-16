{ pkgs, pkgs-unstable, ... }:

{
  imports = [
    ./ansible.nix
    ./nix.nix
    ./python.nix
  ];

  home.packages = [
    pkgs.gh
    pkgs-unstable.codex
  ];
}
