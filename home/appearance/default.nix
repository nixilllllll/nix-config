{ pkgs, ... }:

{
  home.packages = with pkgs; [
    bibata-cursors
    papirus-icon-theme
    gruvbox-plus-icons
  ];
}
