{ ... }:

{
  programs.steam = {
    enable = true;
    gamescopeSession = {
      enable = true;
      # Only for Nomad!!!
      args = [
        "--force-composition"
        "--prefer-output"
        "DP-3,DP-1,eDP-1"
      ];
    };
  };

  programs.gamescope.enable = true;
}
