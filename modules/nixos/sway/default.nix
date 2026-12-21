{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.sway;
in {
  options = {
    userConf.sway = {
      enable = lib.mkEnableOption "Whether to enable sway";
    };
  };

  config = lib.mkIf cfg.enable {
    programs.sway.enable = true;

    services.xserver = {
      enable = true;
      resolutions = [
        {
          x = 1920;
          y = 1080;
        }
      ];
    };

    xdg.portal = {
      enable = true;
      wlr.enable = true;
      # Sway doesn't ship a file chooser portal, so add gtk for that
      extraPortals = [pkgs.xdg-desktop-portal-gtk];
      config.sway = {
        default = ["gtk"];
        "org.freedesktop.impl.portal.ScreenCast" = "wlr";
        "org.freedesktop.impl.portal.Screenshot" = "wlr";
      };
      config.screencast = {
        chooser_type = "simple";
        chooser_cmd = "${pkgs.slurp}/bin/slurp -f %o -or";
      };
    };
    systemd.user.services.xdg-desktop-portal-wlr.path = [pkgs.fuzzel];
  };
}
