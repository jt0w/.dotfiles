{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.bluetooth;
in {
  options = {
    userConf.bluetooth = {
      enable = lib.mkEnableOption "Whether to enable bluetooth";
    };
  };

  config = lib.mkIf cfg.enable {
    hardware.bluetooth.enable = true;
    hardware.bluetooth.powerOnBoot = true; # powers up the default Bluetooth controller on boot
    services.blueman.enable = true; # blueman
  };
}
