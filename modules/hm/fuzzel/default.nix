{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.fuzzel;
in {
  options = {
    userConf.fuzzel = {
      enable = lib.mkEnableOption "Enable Fuzzel";
    };
  };
  config = lib.mkIf cfg.enable {
    programs.fuzzel = {
      enable = true;
      settings.main.terminal = "${pkgs.foot}/bin/foot";
    };
  };
}
