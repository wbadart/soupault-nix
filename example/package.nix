{ buildSoupaultSite }:
buildSoupaultSite {
  name = "example";
  src = ./src;
  config = { lib, pkgs, ... }: {
    preprocessors.md = lib.getExe pkgs.cmark;
  };
}
