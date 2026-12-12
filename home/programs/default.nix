{ pkgs, pkgs-unstable, ... }:

{
  imports = [
    ./alacritty.nix
    ./browsers.nix
    ./communication.nix
  ];

  home.packages = with pkgs; [
    pkgs-unstable.spotify
    pkgs-unstable.zed-editor
    obsidian
    onlyoffice-desktopeditors
    nautilus
  ];
}
