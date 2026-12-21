{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.shells;
in {
  options = {
    userConf.shells = {
      enable = lib.mkEnableOption "Whether to enable shells" // {default = true;};
    };
  };

  config = lib.mkIf cfg.enable {
    environment.shells = with pkgs; [bash];
    users.defaultUserShell = pkgs.bash;
  };
}
