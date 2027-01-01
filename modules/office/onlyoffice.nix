{ pkgs, primaryUser, ... }:

{
  home-manager.users.${primaryUser} = {
    programs.onlyoffice = {
      enable = true;
      settings.titlebar = "system";
    };

    fonts.fontconfig.enable = true;

    home.packages = with pkgs; [
      corefonts
      vista-fonts
    ];
  };
}
