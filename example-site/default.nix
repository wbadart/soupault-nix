let
  inputs = import ../npins;
in
{
  pkgs ? import inputs.nixpkgs { },
}:
pkgs.callPackage ./package.nix {
  buildSoupaultSite = pkgs.callPackage ../soupault-nix {
    soupault = pkgs.callPackage ../vendor/soupault/package.nix { };
  };
}
