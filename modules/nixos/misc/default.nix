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
      enable = lib.mkEnableOption "Whether to enable misc" // {default = true;};
      opentabletdriver.enable = lib.mkEnableOption "Whether to enable opentabletdriver" // {default = true;};
    };
  };

  config = lib.mkIf cfg.enable {
    time.timeZone = "Europe/Berlin";

    # Select internationalisation properties.
    i18n.defaultLocale = "en_GB.UTF-8";

    i18n.extraLocaleSettings = {
      LC_ADDRESS = "de_DE.UTF-8";
      LC_IDENTIFICATION = "de_DE.UTF-8";
      LC_MEASUREMENT = "de_DE.UTF-8";
      LC_MONETARY = "de_DE.UTF-8";
      LC_NAME = "de_DE.UTF-8";
      LC_NMERIC = "de_DE.UTF-8";
      #    LC_PAPER = "de_DE.UTF-8";
      #    LC_TELEPHONE = "de_DE.UTF-8";
      #    LC_TIME = "de_DE.UTF-8";
    };

    # Configure keymap in X11
    services.xserver.xkb = {
      layout = "de";
      variant = "";
    };
    console.keyMap = "de";

    hardware.opentabletdriver.enable = cfg.opentabletdriver.enable;
    programs.appimage = {
      enable = true;
      binfmt = true;
    };
    services.flatpak.enable = true;

    users.users.lukas = {
      isNormalUser = true;
      description = "Lukas";
      extraGroups = [
        "networkmanager"
        "wheel"
        "libvirtd"
        "docker"
        "audio"
        "wireshark"
        "storage"
        "uinput"
        "lp"
        "scanner"
      ];
      packages = [];
    };

    services.openssh.enable = true;
    programs.ente-auth.enable = true;
    programs.kdeconnect.enable = true;
  };
}
