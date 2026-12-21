{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.printing;
in {
  options = {
    userConf.printing = {
      enable = lib.mkEnableOption "Whether to enable printing" // {default = true;};
    };
  };

  config = lib.mkIf cfg.enable {
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    hardware.sane.enable = true;
    services.printing = {
      enable = true;
      drivers = with pkgs; [
        cups-filters
        cups-browsed
      ];
    };
  };
}
