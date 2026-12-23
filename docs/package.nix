{
  buildSoupaultSite,
  lib,
  nixosOptionsDoc,
  runCommand,
  soupault,
}:
let
  options = nixosOptionsDoc {
    options = lib.evalModules { modules = [ (import ../src/module.nix soupault) ]; };
  };
in
buildSoupaultSite (self: {
  name = "soupault-nix-docs";
  src = runCommand "soupault-nix-docs-source" { } ''
    mkdir "$out"
    cp ${../README.md} "$out/index.md"
    cp ${options.optionsCommonMark} "$out/options.md"
  '';
  config = {
    settings = {
      site_dir = ".";
      default_content_selector = "main";
      default_template_file = ./template.html;
      markdown_smart_punctuation = false;
      verbose = true;
    };
    widgets.absolute = {
      widget = "absolute_links";
      prefix = "https://github.com/wbadart/soupault-nix/tree/main";
      exclude_target_regex = "^/soupault-nix/";
    };
  };
})
