{
  pkgs,
  flake-dir,
  lib,
  config,
  ...
}: let
  cfg = config.userConf.stylix;
in {
  options = {
    userConf.stylix = {
      enable = lib.mkEnableOption "enable stylix";
    };
  };

  config = lib.mkIf cfg.enable {
    stylix.enable = true;
    stylix.image = flake-dir + /bgs/pixel/dusty_lilac.png;

    stylix.base16Scheme = "${flake-dir}/modules/shared/ef-dream.yaml";
    stylix.polarity = "dark";

    stylix.cursor.package = pkgs.phinger-cursors;
    stylix.cursor.name = "phinger-cursors-dark";
    stylix.cursor.size = 16;

    stylix.opacity = {
      applications = 0.9;
      desktop = 0.9;
      popups = 0.9;
      terminal = 0.9;
    };

    stylix.fonts = {
      sizes = {
        terminal = 14;
      };
      monospace = {
        name = "Iosevka Jt0w NerdFont Mono";
        package = pkgs.iosevka.override {
          set = "jt0w";
          privateBuildPlan = {
            family = "Iosevka Jt0w";
            spacing = "term";
            serifs = "sans";
            noCvSs = true;
            exportGlyphNames = false;
            variants = {
              inherits = "ss15";
              weights = {
                extralight = {
                  css = 200;
                  menu = 200;
                  shape = 200;
                };
                light = {
                  css = 300;
                  menu = 300;
                  shape = 300;
                };
                regular = {
                  css = 400;
                  menu = 400;
                  shape = 400;
                };
                medium = {
                  css = 500;
                  menu = 500;
                  shape = 500;
                };
                semibold = {
                  css = 600;
                  menu = 600;
                  shape = 600;
                };
                bold = {
                  css = 700;
                  menu = 700;
                  shape = 700;
                };
              };
            };
          };
        };
      };
    };

    qt.enable = true;
  };
}
