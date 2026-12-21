{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.audio;
in {
  options = {
    userConf.audio = {
      enable = lib.mkEnableOption "Whether to enable audio" // {default = true;};
    };
  };

  config = lib.mkIf cfg.enable {
    security.rtkit.enable = true;
    services.pipewire = {
      enable = lib.mkForce true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
    };
    services.pipewire.wireplumber.enable = true;
    environment.sessionVariables.ALSA_AUDIO_OUT = "pipewire";
    musnix.enable = true;
  };
}
