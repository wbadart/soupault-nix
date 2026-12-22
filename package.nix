{
  callPackage,
  lib,
  nixosOptionsDoc,
  pkgs,
  soupault,
  treefmt-nix,
}:
rec {
  buildSoupaultSite = callPackage ./src { };
  default = buildSoupaultSite;

  docs = nixosOptionsDoc {
    options = lib.evalModules { modules = [ (import ./src/module.nix soupault) ]; };
  };

  fmt = treefmt-nix.mkWrapper pkgs {
    programs.just.enable = true;
    programs.nixfmt.enable = true;

    programs.mdformat = {
      enable = true;
      excludes = [ "docs/*.md" ];
    };
  };
}
