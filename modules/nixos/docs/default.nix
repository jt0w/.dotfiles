{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.docs;
in {
  options = {
    userConf.docs = {
      enable = lib.mkEnableOption "Whether to enable docs";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      pkgs.man-pages
      pkgs.man-pages-posix
      pkgs.xorg.xinit
    ];
    documentation.dev.enable = true;
    documentation.man = {
      enable = true;
      generateCaches = true;
    };
  };
}
