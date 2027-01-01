{ inputs, pkgs-unstable, primaryUser, ... }:

{
  imports = [ inputs.home-manager.nixosModules.home-manager ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    extraSpecialArgs = { inherit pkgs-unstable; };

    users.${primaryUser} = {
      imports = [ ../../home ];
      home.username = primaryUser;
      home.stateVersion = "26.05";
    };
  };
}
