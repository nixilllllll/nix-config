{ primaryUser, ... }:

{
  imports = [
    ./tools.nix
  ];

  home-manager.users.${primaryUser} = {
    programs.navi = {
      enable = true;
      enableZshIntegration = true;
    };
  };
}
