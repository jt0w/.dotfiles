{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.virtualisation;
in {
  options = {
    userConf.virtualisation = {
      enable = lib.mkEnableOption "Whether to enable virtualisation";
    };
  };

  config = lib.mkIf cfg.enable {
    virtualisation.docker = {
      enable = true;
      enableNvidia = true;
    };

    systemd.services.docker = {
      wantedBy = lib.mkForce ["graphical.target"];
      after = lib.mkForce ["graphical.target"];
    };

    virtualisation.libvirtd = {
      enable = false;

      qemu = {
        # ovmf.enable = true;
        # ovmf.packages = [pkgs.OVMFFull.fd];
        swtpm.enable = true;
      };
    };

    programs.virt-manager.enable = true;
    environment.etc = {
      "ovmf/edk2-x86_64-secure-code.fd" = {
        source = config.virtualisation.libvirtd.qemu.package + "/share/qemu/edk2-x86_64-secure-code.fd";
      };

      "ovmf/edk2-i386-vars.fd" = {
        source = config.virtualisation.libvirtd.qemu.package + "/share/qemu/edk2-i386-vars.fd";
      };
    };
  };
}
