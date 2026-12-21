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
    home.packages = with pkgs; [
      prismlauncher
      blockbench
      openttd
      beyond-all-reason
      freeorion
    ];
  };
}
