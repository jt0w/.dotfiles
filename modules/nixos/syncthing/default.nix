{
  user,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.syncthing;
in {
  options = {
    userConf.syncthing = {
      enable = lib.mkEnableOption "Enable Syncthing";
    };
  };

  config = lib.mkIf cfg.enable {
    services.syncthing = {
      enable = true;
      user = user;
      group = "users";
      dataDir = "/home/${user}";
      openDefaultPorts = true;
      settings = {
        devices = {
          "phone" = { id = "R25NAOZ-I3R6WY5-I4YR44C-5EESYOV-QTJ7EYG-TAHZ5PO-DKDRDVL-UAQONAY"; };
		  "dies"=	{ id = "UDLCAX4-TWOPFGU-HSC3YZS-6K7VFHS-3AUU5QR-HROFANM-4AX4WQO-54KENAG"; };
		  "nox" =	{ id = "JNN7QIV-QZYCHVM-2C3JFL7-2Y5T6I3-OLDEFCD-ULPNRQT-HAJVDAP-BUHP6QT"; };
        };
        folders = {
          "Org" = {
            path = "/home/${user}/org";
            devices = ["phone" "nox" "dies"];
          };
		  "Dotfiles" = {
			path = "/home/${user}/.dotfiles";
            devices = ["nox" "dies"];
		  };
		  "Emacs" = {
			path = "/home/${user}/.emacs";
            devices = ["nox" "dies"];
		  };
        };
      };
    };
  };
}
