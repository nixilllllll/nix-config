{ pkgs-unstable, primaryUser, ... }:

{
  home-manager.users.${primaryUser} = {
    programs.thunderbird = {
      enable = true;
      package = pkgs-unstable.thunderbird;
    };
  };
}
