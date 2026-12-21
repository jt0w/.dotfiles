{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.nix;
in {
  options = {
    userConf.nix = {
      enable = lib.mkEnableOption "Whether to enable nix" // {default = true;};
    };
  };

  config = lib.mkIf cfg.enable {
    programs.nh = {
      enable = true;
      clean.enable = true;
    };
    nixpkgs.config.allowUnfree = true;
    system.stateVersion = "23.05"; # Did you read the comment?
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    nix.settings.trusted-users = ["lukas"];
  };
}
