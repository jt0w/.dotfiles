{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.art;
in {
  options = {
    userConf.art = {
      enable = lib.mkEnableOption "Whether to enable art";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      libresprite
      krita
      digikam
    ];
  };
}
