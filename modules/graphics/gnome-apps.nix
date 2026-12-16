{ pkgs, primaryUser, ... }:

{
  services = {
    gvfs.enable = true;
    udisks2.enable = true;
    gnome.sushi.enable = true;
  };

  programs.dconf.enable = true;

  home-manager.users.${primaryUser} = {
    home.packages = with pkgs; [
      nautilus    # File manager
      loupe       # Image viewer
      papers      # Document viewer
      decibels    # Audio player
      showtime    # Video player
      file-roller # Archive manager
    ];
  };
}
