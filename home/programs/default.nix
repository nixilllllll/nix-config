{ pkgs, pkgs-unstable, ... }:

{
  imports = [
    ./alacritty.nix
    ./browsers.nix
    ./communication.nix
    ./onlyoffice.nix
  ];

  home.packages = with pkgs; [
    pkgs-unstable.spotify
    pkgs-unstable.zed-editor
    obsidian
    nautilus
  ];
}
