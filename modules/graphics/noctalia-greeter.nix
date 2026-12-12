{ pkgs, pkgs-unstable, ... }:

{
  services.displayManager.noctalia-greeter = {
    enable = true;
    package = pkgs-unstable.noctalia-greeter;

    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
    };

    passwordlessSyncUsers = [ "xbscure" ];

    settings = {
      output = {
        scale = 1.0;
        use_synced_settings = false;

        width = 1920;
        height = 1080;
      };
      
      cursor.size = 24;
      keyboard.layout = "us";

      appearance = {
        hide_logo = true;
        scheme = "Synced";
        password_style = "random";
        font_family = "Inter";
        scheme_selector_position = "hidden";
      };
    };
  };
}
