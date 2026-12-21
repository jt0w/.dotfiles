{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.games;
in {
  options = {
    userConf.games = {
      enable = lib.mkEnableOption "Whether to enable games";
    };
  };

  config = lib.mkIf cfg.enable {
    programs.steam.enable = true;
    programs.gamemode.enable = true;
    programs.gamescope.enable = true;
    programs.obs-studio.enable = true;
  };
}
