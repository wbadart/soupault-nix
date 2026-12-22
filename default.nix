let
  inputs = import ./npins;
in
{
  pkgs ? import inputs.nixpkgs { },
}:
pkgs.callPackage ./package.nix { }
