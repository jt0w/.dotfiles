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
          "phone" = {id = "R25NAOZ-I3R6WY5-I4YR44C-5EESYOV-QTJ7EYG-TAHZ5PO-DKDRDVL-UAQONAY";};
        };
        folders = {
          "Org" = {
            path = "/home/${user}/org";
            devices = ["phone"];
          };
        };
      };
    };
  };
}
