{ inputs, ... }:
{
  imports = [ inputs.nixos-plymouth.nixosModules.default ];

  x-plymouth = {
    variant = "dark";
    brightness = 40;
  };

  boot = {
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "splash"
      "boot.shell_on_fail"
      "udev.log_priority=3"
      "rd.systemd.show_status=auto"
    ];
  };

  systemd.services."plymouth-quit-wait".enable = false;
  systemd.services."plymouth-quit".unitConfig.After = [ "multi-user.target" ];
}
