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

  nixpkgs.config = {
    allowUnfree = true;
    allowUnfreePredicate = true;
    permittedInsecurePackages = [
      "firefox-esr-140-bin-unwrapped-140.17.0esr"
    ];
  };
}
