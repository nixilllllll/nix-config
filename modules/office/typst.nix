{ pkgs, primaryUser, ... }:

{
  home-manager.users.${primaryUser} = {
    home.packages = with pkgs; [
      typst
      tinymist
      typstyle
    ];
  };
}
