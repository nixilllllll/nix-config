{ pkgs, primaryUser, ... }:

{
  home-manager.users.${primaryUser} = {
    home.packages = with pkgs; [
      bibata-cursors
      papirus-icon-theme
      gruvbox-plus-icons
    ];
  };
}
