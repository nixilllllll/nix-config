{ pkgs, primaryUser, ... }:

{
  home-manager.users.${primaryUser} = {
    home.packages = with pkgs; [
      ansible
      ansible-lint
      sshpass
    ];
  };
}
