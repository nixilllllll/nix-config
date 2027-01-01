{ inputs, primaryUser, ... }:

{
  imports = [ inputs.home-manager.nixosModules.home-manager ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";

    users.${primaryUser} = {
      home.username = primaryUser;
      home.stateVersion = "26.05";
    };
  };
}
