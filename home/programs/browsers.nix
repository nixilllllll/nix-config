{ pkgs-unstable, ... }:

{
  home.packages = with pkgs-unstable; [
    firefox
    chromium
  ];
}
