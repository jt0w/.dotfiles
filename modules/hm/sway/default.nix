{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.userConf.sway;
in {
  imports = [
    ./bar.nix
    ./kanshi.nix
  ];

  options = {
    userConf.sway = {
      enable = lib.mkEnableOption "Enable sway";
    };
  };
  config = lib.mkIf cfg.enable {
    wayland.windowManager.sway = {
      enable = true;
      wrapperFeatures.gtk = true; # Fixes common issues with GTK 3 apps
      extraOptions = [
        "--unsupported-gpu"
      ];
      config = {
        window = {
          titlebar = false;
          hideEdgeBorders = "smart";
        };
        startup = [
          {
            always = true;
            command = "wl-copy";
          }
        ];
        bars = [
          {
            command = "waybar";
          }
        ];
        gaps = {
          inner = 2;
          outer = 4;
        };

        input = {
          "*" = {
            xkb_layout = "de";
          };
        };

        modifier = "Mod4";
        terminal = "foot";
        keybindings = let
          mod = config.wayland.windowManager.sway.config.modifier;
          terminal = config.wayland.windowManager.sway.config.terminal;
          filemanager = "thunar";
          browser = "librewolf";
        in
          lib.mkOptionDefault {
            "${mod}+Return" = "exec ${terminal}";
            "${mod}+shift+f" = "exec ${filemanager}";
            "${mod}+b" = "exec ${browser}";
            "${mod}+q" = "kill";
            "${mod}+d" = "exec fuzzel -f 'JetBrainsMono Nerd Font Mono'-16";
            "${mod}+shift+v" = "exec cliphist list | fuzzel -d -f 'JetBrainsMono Nerd Font Mono'-16 | cliphist decode | wl-copy";
            "${mod}+t" = "exec grim ~/HDD/Pictures/$(date +'screenshot_%Y-%m-%d-%H%M%S.png')";
            "${mod}+shift+t" = "exec slurp | grim -g - ~/HDD/Pictures/$(date +'screenshot_%Y-%m-%d-%H%M%S.png')";
            "${mod}+a" = "exec foot -e pulsemixer";
          };
      };
    };
    home.packages = with pkgs; [
      wl-clipboard
      slurp
      grim
    ];
    services.fnott.enable = true;
    services.autotiling.enable = true;
  };
}
