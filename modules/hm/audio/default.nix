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
      enable = lib.mkEnableOption "Whether to enable audio";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      qpwgraph
      pulsemixer

      ardour
      jamulus
      sonobus
      audacity
      bespokesynth
      audacious
      audacious-plugins

      musescore
      muse-sounds-manager
      distrho-ports
      carla
      neural-amp-modeler-lv2
      helm
      odin2
      tunefish
      redux
      surge
      surge-XT
      lsp-plugins
      dexed
      drumkv1
      samplv1
      synthv1
      drumgizmo
      x42-plugins
      x42-avldrums
      x42-gmsynth
      geonkick
      calf
      fluidsynth
      zynaddsubfx
      cardinal
      artyFX
      bchoppr
      dragonfly-reverb
      infamousPlugins
      oxefmsynth
      sfizz
      chow-kick
      chow-phaser
      chow-centaur
      chow-tape-model
      swh_lv2
      airwindows
      wolf-shaper
      tap-plugins
      aether-lv2
      ninjas2
      stochas
      fire
      bslizr
      linuxsampler
      qsampler
    ];
  };
}
