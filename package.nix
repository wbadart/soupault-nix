{
  callPackage,
  pkgs,
  treefmt-nix,
}:
rec {
  buildSoupaultSite = callPackage ./src { };
  default = buildSoupaultSite;

  docs = callPackage ./docs/package.nix {
    inherit buildSoupaultSite;
  };

  fmt = treefmt-nix.mkWrapper pkgs {
    programs.just.enable = true;
    programs.nixfmt.enable = true;
    programs.mdformat.enable = true;
  };
}
