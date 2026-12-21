{
  inputs,
  pkgs,
  theme,
  config,
  lib,
  ...
}: let
  crispasr = pkgs.callPackage ./../../pkgs/crispasr.nix {};
  model = "${config.home.homeDirectory}/models/cohere-transcribe-2-nano-q8_0-dec-q4_k.gguf";
  cfg = config.userConf.emacs;
in {
  options = {
    userConf.emacs = {
      enable = lib.mkEnableOption "Enable emacs";
      defaultEditor = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Whether to make Emacs the default $EDITOR";
      };
    };
  };

  config = lib.mkIf cfg.enable {
    home.sessionVariables = lib.mkIf cfg.defaultEditor {
      EDITOR = "emacs";
    };
    stylix.targets.emacs.enable = false;
    programs.emacs = {
      enable = true;
      package = inputs.emacs-config.packages.${pkgs.stdenv.hostPlatform.system}.default;
    };
    home.packages = with pkgs; [
      zotero
      crispasr
    ];

    systemd.user.services.crispasr = {
      Unit.Description = "CrispASR speech recognition server";
      Service = {
        ExecStart = "${crispasr}/bin/crispasr --server --backend cohere_v2 -m ${model} --vad --port 8003";
        Restart = "on-failure";
        RestartSec = 5;
      };
      Install.WantedBy = ["default.target"];
    };
  };
}
