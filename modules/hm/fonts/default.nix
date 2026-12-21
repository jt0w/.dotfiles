{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.fonts;
in {
  options = {
    userConf.fonts = {
      enable = lib.mkEnableOption "Whether to enable fonts" // {default = true;};
    };
  };

  config = lib.mkIf cfg.enable {
    fonts.fontconfig = {
      enable = true;
      defaultFonts.monospace = [
        "Iosevka Jt0w"
        "Symbols Nerd Font Mono"
      ];
    };

    home.packages = with pkgs; [
      fira-math
      corefonts
      cm_unicode
      font-awesome
    ];
  };
}
