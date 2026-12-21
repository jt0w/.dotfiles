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
        credentials = {
          "https://github.com".helper = "!/home/lukas/.nix-profile/bin/gh auth git-credential";
          "https://gist.github.com".helper = "!/home/lukas/.nix-profile/bin/gh auth git-credential";
        };
      };
    };
    home.packages = with pkgs; [
      git-extras
      git-crypt
      gh
    ];
  };
}
