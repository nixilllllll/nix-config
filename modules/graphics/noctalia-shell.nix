{ pkgs, pkgs-unstable, ... }:

{
  programs.noctalia = {
    enable = true;
    package = pkgs-unstable.noctalia;
  };

  # --- BRIGHTNESS CONTROL ---
  hardware.i2c.enable = true;
  users.users.xbscure.extraGroups = [ "i2c" ];

  environment.systemPackages = with pkgs; [
    ddcutil
    brightnessctl
  ];
}
