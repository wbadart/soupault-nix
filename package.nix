{
  callPackage,
  lib,
  nixosOptionsDoc,
}:
rec {
  buildSoupaultSite = callPackage ./soupault-nix;
  default = buildSoupaultSite;

  docs = nixosOptionsDoc {
    options = lib.evalModules { modules = [ ./soupault-nix/module.nix ]; };
  };
}
