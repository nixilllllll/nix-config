{ pkgs, pkgs-unstable, primaryUser, ... }:

{
  imports = [
    ./alacritty.nix
    ./browsers.nix
    ./communication.nix
  ];

  home-manager.users.${primaryUser} = {
    home.packages = with pkgs; [
      pkgs-unstable.spotify
      pkgs-unstable.zed-editor
      obsidian
      nautilus
    ];
  };
}
