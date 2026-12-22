let
  inputs = import ./npins;
in
{
  pkgs ? import inputs.nixpkgs { },
  treefmt-nix ? import inputs.treefmt-nix,
}:
pkgs.callPackage ./package.nix {
  inherit treefmt-nix;
}
