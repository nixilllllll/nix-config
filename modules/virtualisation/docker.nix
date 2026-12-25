{ pkgs, primaryUser, ... }:

{
  virtualisation.docker = {
    enable = true;
    enableOnBoot = false;
  };
  
  users.groups.docker.members = [ primaryUser ];

  environment.systemPackages = with pkgs; [
    docker-compose
  ];
}
