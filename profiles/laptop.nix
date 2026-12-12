{ ... }:

{
  imports = [
    ../modules/hardware/network.nix
    ../modules/hardware/power.nix
    ../modules/hardware/pipewire.nix
    ../modules/hardware/bluetooth.nix
  ];
}
