{
  config,
  lib,
  ...
}: let
  cfg = config.userConf.kanata;
in {
  options = {
    userConf.kanata = {
      enable = lib.mkEnableOption "Enable Kanata";
    };
  };
  config = lib.mkIf cfg.enable {
    systemd.services."kanata-default".serviceConfig.SupplementaryGroups = [
      "input"
      "uinput"
    ];
    services.kanata = {
      enable = true;
      keyboards = {
        default = {
          extraDefCfg = "process-unmapped-keys yes";
          config = ''
            			(defsrc
                       caps
                      )

                      (deflayer base
                       lctl
                      )
          '';
        };
      };
    };
  };
}
