{
  callPackage,
  lib,
  nixosOptionsDoc,
  soupault,
}:
rec {
  buildSoupaultSite = callPackage ./soupault-nix { };
  default = buildSoupaultSite;

  docs = nixosOptionsDoc {
    options = lib.evalModules { modules = [ (import ./soupault-nix/module.nix soupault) ]; };
  };
}
