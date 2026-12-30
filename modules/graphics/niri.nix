{ pkgs, pkgs-unstable, ... }:

{
  imports = [
    ./noctalia-shell.nix
    ./noctalia-greeter.nix
    ./gnome-apps.nix
  ];

  programs.niri = {
    enable = true;
    useNautilus = true;
    package = pkgs-unstable.niri;
  };

  environment.systemPackages = with pkgs; [
    xwayland-satellite
  ];
}
