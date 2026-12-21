{
  config,
  lib,
  pkgs,
  flake-dir,
  ...
}: let
  cfg = config.userConf.sops;
in {
  options.userConf.sops.enable = lib.mkEnableOption "Enable Sops";
  config = lib.mkIf cfg.enable {
    sops = {
      age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
      defaultSopsFile = flake-dir + /secrets/secrets.yaml;
      secrets = {
        email_password = {};
        iserv_password = {};
      };
    };
    home.packages = with pkgs; [
      sops
      age
    ];
  };
}
