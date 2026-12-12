{ pkgs, ... }:

{
  fonts.fontconfig.enable = true;

  home.packages = with pkgs; [
    onlyoffice-desktopeditors
    corefonts
    vista-fonts
  ];
}
