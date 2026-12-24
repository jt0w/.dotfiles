{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.git;
in {
  options = {
    userConf.git.enable = lib.mkEnableOption "Enable git userconfig" // {default = true;};
  };
  config = lib.mkIf cfg.enable {
    programs.git = {
      enable = true;
      package = pkgs.gitFull;

      settings = {
        user = {
          email = "108518296+jt0w@users.noreply.github.com";
          name = "jt0w";
        };
      };
    };

    programs.gh = {
	  enable = true;
      gitCredentialHelper.enable = true;
    };

    home.packages = with pkgs; [
      git-extras
      git-crypt
    ];
  };
}



