{
  callPackage,
  pkgs,
  treefmt-nix,
}:
let
  buildSoupaultSite = callPackage ./src { };
in
{
  inherit buildSoupaultSite;

  docs = callPackage ./docs/package.nix {
    inherit buildSoupaultSite;
  };
  fmt = treefmt-nix.mkWrapper pkgs {
    programs.just.enable = true;
    programs.mdformat.enable = true;
    programs.nixfmt.enable = true;
    programs.oxfmt.enable = true;
  };
}
