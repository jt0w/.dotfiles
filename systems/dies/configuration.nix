# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page and in the NixOS manual (accessible by running ‘nixos-help’).
{
  pkgs,
  overlays,
  config,
  lib,
  ...
}: {
  userConf = {
    kanata.enable = true;
    syncthing.enable = true;
    docs.enable = true;
    sway.enable = true;
  };
}
