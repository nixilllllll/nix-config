{ ... }:

{
  boot.loader.efi.canTouchEfiVariables = true;

  boot.loader.grub = {
    enable = true;
    device = "nodev";
    efiSupport = true;
    useOSProber = true;
  };

  boot.plymouth = {
    enable = true;
    theme = "bgrt";
  };

  boot.consoleLogLevel = 0;
  boot.initrd.verbose = false;

  boot.kernelParams = [
    "nvidia-drm.modeset=1"
    "nvidia-drm.fbdev=1"

    "quiet"
    "splash"
    "boot.shell_on_fail"
    "systemd.show_status=false"
    "rd.systemd.show_status=false"
    "rd.udev.log_level=emerg"
    "udev.log_level=emerg"
    "vt.global_cursor_default=0"
  ];
}
