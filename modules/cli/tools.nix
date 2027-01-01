{ pkgs, primaryUser, ... }:

{
  home-manager.users.${primaryUser} = {
    home.packages = with pkgs; [
      bat
      ripgrep
      btop-cuda
      eza
      fastfetch
      charm-freeze
      helix
      lazygit
      zellij
    ];
  };
}
