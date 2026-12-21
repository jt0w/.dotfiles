{
  inputs,
  pkgs,
  theme,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.neovim;
in {
  options = {
    userConf.neovim = {
      enable = lib.mkEnableOption "Enable Neovim";
      defaultEditor = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Wether to make Emacs the default $EDITOR";
      };
    };
  };

  config = lib.mkIf cfg.enable {
    home.sessionVariables = lib.mkIf cfg.defaultEditor {
      EDITOR = "nvim";
    };

    home.packages = [
      (inputs.neovim-config.packages.${pkgs.stdenv.hostPlatform.system}.default.override {
        base16-theme = theme;
      })
    ];
  };
}
