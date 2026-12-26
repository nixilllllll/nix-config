{ primaryUser, ... }:

{
  home-manager.users.${primaryUser}.imports = [
    ../home/programs/thunderbird.nix
    ../home/programs/onlyoffice.nix
    ../home/programs/typst.nix
  ];
}
