{
  callPackage,
  lib,
  nixosOptionsDoc,
  soupault,
}:
rec {
  buildSoupaultSite = callPackage ./src { };
  default = buildSoupaultSite;

  docs = nixosOptionsDoc {
    options = lib.evalModules { modules = [ (import ./src/module.nix soupault) ]; };
  };
}
