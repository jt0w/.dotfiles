{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.boot;
in {
  options = {
    userConf.boot = {
      enable = lib.mkEnableOption "Whether to enable boot" // {default = true;};
    };
  };

  config = lib.mkIf cfg.enable {
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
    boot.loader.timeout = 0;
    boot.consoleLogLevel = 0;
  };
}
