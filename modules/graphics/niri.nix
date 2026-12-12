{ pkgs, ... }:

{
  imports = [
    ./noctalia-shell.nix
    ./noctalia-greeter.nix
  ];

  programs.niri = {
    enable = true;
    useNautilus = true;
  };

  environment.systemPackages = with pkgs; [
    xwayland-satellite
  ];
}
