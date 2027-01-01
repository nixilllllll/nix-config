{ primaryUser, ... }:

{
  home-manager.users.${primaryUser} = {
    programs.starship.enable = true;
  };
}
