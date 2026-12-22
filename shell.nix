let
  inputs = import ./npins;
in
{
  pkgs ? import inputs.nixpkgs { },
}:
pkgs.mkShellNoCC {
  packages = with pkgs; [
    just
    npins
    soupault
  ];
}
