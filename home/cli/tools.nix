{ pkgs, ... }:

{
  home.packages = with pkgs; [
    bat
    ripgrep
    btop-cuda
    eza
    fastfetch
    helix
    lazygit
    zellij
  ];
}
