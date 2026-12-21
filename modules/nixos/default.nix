{lib, ...}: {
  imports = lib.pipe ./. [
    lib.readDir
    (lib.filterAttrs (name: type:
      name
      != "default.nix"
      && (
        lib.hasSuffix ".nix" name
        || type == "directory"
      )))
    (lib.mapAttrsToList (name: _: ./. + "/${name}"))
  ];
}
