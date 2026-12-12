{ pkgs-unstable, ... }:

{
  imports = [
    ./ansible.nix
    ./nix.nix
    ./python.nix
  ];

  home.packages = [ pkgs-unstable.codex ];
}
