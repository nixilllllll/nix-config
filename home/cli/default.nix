{
  imports = [
    ./tools.nix
  ];

  programs.navi = {
    enable = true;
    enableZshIntegration = true;
  };
}
