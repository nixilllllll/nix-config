{ config, lib, pkgs, ... }:

let
  configDir = "${config.xdg.configHome}/onlyoffice";
in
{
  fonts.fontconfig.enable = true;

  # Keep the rest of DesktopEditors.conf writable by OnlyOffice.
  home.activation.onlyofficeTitlebar = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run mkdir -p "${configDir}"
    run ${pkgs.crudini}/bin/crudini --set --ini-options=nospace \
      "${configDir}/DesktopEditors.conf" General titlebar system
  '';

  home.packages = with pkgs; [
    onlyoffice-desktopeditors
    corefonts
    vista-fonts
  ];
}
