{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.kernel;
in {
  options = {
    userConf.kernel = {
      enable = lib.mkEnableOption "Whether to enable kernel" // {default = true;};
    };
  };

  config = lib.mkIf cfg.enable {
    boot.kernelPackages = pkgs.linuxPackages;
    hardware.enableAllFirmware = true;
    boot.kernelModules = ["uinput"];
    services.udev.packages = with pkgs; [qmk-udev-rules];
    services.udev.extraRules = ''
      ACTION=="add", SUBSYSTEM=="pci", DRIVER=="pcieport", ATTR{power/wakeup}="disabled"
      KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput", GROUP="input", MODE="0660"
    '';
    security.polkit.enable = true;

    services.devmon.enable = true;
    services.gvfs.enable = true;
    services.udisks2.enable = true;
  };
}
