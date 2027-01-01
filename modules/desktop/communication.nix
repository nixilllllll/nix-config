{ pkgs-unstable, primaryUser, ... }:

{
  home-manager.users.${primaryUser} = {
    home.packages = with pkgs-unstable; [
      telegram-desktop
      vesktop
    ];
  };
}
