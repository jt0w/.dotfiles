{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.util;
in {
  options = {
    userConf.util = {
      enable = lib.mkEnableOption "Whether to enable util";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      gdb
      gf
      xxd
      fasm
      gnumake
      gcc
      cloc
      unzip
      util-linux
      fyi
      sl
      cowsay
      inetutils
      alejandra
      calc
      fzf
      man
      wget
      file
      htop
      appimage-run
      killall
      ripgrep
      ffmpeg
      swayimg
      sshfs

      kicad
      (pkgs.python3.withPackages (ps: [ps.kicad-python]))
    ];

	services.udiskie.enable = true;
	services.ssh-agent.enable = true;
  };
}
