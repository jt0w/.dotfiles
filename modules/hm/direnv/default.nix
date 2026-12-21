{
  config,
  lib,
  ...
}: let
  cfg = config.userConf.direnv;
in {
  options = {
    userConf.direnv.enable = lib.mkEnableOption "Enable Direnv";
  };

  config = lib.mkIf cfg.enable {
    programs.direnv = {
      enable = true;
    };
  };
}
