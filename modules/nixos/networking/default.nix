{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.networking;
in {
  options = {
    userConf.networking = {
      enable = lib.mkEnableOption "Whether to enable networking" // {default = true;};
      wifi.enable = lib.mkEnableOption "Enable wifi" // {default = true;};
    };
  };

  config = lib.mkIf cfg.enable {
    networking.networkmanager.enable = true;
    systemd.services.NetworkManager-wait-online.wantedBy = lib.mkForce [];
    networking.nameservers = [
      "192.168.178.1"
      "8.8.8.8"
      "1.1.1.1"
    ];
    networking.wireless.enable = cfg.wifi.enable;
    #  networking.firewall.extraCommands = ''
    #    iptables -I nixos-fw -s 172.16.0.0/12 -p tcp --dport 11434 -j nixos-fw-accept
    #  '';
  };
}
