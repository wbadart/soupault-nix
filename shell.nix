let
  inputs = import ./npins;
in
{
  pkgs ? import inputs.nixpkgs { },
}:
pkgs.mkShellNoCC {
  packages = with pkgs; [
    (callPackage ./vendor/soupault/package.nix { })
    npins
  ];
}
