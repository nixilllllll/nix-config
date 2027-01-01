{ pkgs, primaryUser, ... }:

{
  programs.zsh.enable = true;
  users.users.${primaryUser}.shell = pkgs.zsh;

  home-manager.users.${primaryUser} = {
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      oh-my-zsh = {
        enable = true;
        plugins = [ "git" "sudo" ];
      };

      initContent = ''
        zstyle ':completion:*' menu select
      '';
    };
  };
}
