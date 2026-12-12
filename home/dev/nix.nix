{ config, pkgs, ... }:

{
  programs.nh = {
    enable = true;
    flake = "${config.xdg.configHome}/nixos";
  };

  home.packages = with pkgs; [
    nixd
    statix
  ];
}
