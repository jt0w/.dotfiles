{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.misc;
in {
  options = {
    userConf.misc = {
      enable = lib.mkEnableOption "Wether to enable misc functionality" // {default = true;};
    };
  };

  config = lib.mkIf cfg.enable {
    services.cliphist.enable = true;
    programs.fastfetch.enable = true;
    programs.mpv.enable = true;
    services.gpg-agent = {
      enable = true;
      pinentry.package = pkgs.pinentry-curses;
    };
    programs.gpg.enable = true;
    programs.anki.enable = true;
  };
}
