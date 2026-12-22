{pkgs,config,lib,...}:let
  cfg = config.userConf.virtualisation;
in{
  options = {
	userConf.virtualisation = {
	  enable = lib.mkEnableOption "Whether to enable virtualisation";
	};
  };

  config = lib.mkIf cfg.enable {
	dconf.settings = {
      "org/virt-manager/virt-manager/connections" = {
		autoconnect = ["qemu:///system"];
		uris = ["qemu:///system"];
      };
	};
  };
}
