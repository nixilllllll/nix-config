{ ... }:

{
  boot = {
    loader = {
      efi.canTouchEfiVariables = true;

      grub = {
        enable = true;
        device = "nodev";
        efiSupport = true;
        useOSProber = true;
      };
    };

    plymouth = {
      enable = true;
      theme = "bgrt";
    };

    consoleLogLevel = 0;

    kernelParams = [
      "nvidia-drm.modeset=1"
      "nvidia-drm.fbdev=1"

      "quiet"
      "splash"
      "systemd.show_status=false"
      "rd.systemd.show_status=false"
      "rd.udev.log_level=emerg"
      "udev.log_level=emerg"
      "vt.global_cursor_default=0"
    ];
  };
}
