{
  buildSoupaultSite,
  lib,
  nixosOptionsDoc,
  python314Packages,
  runCommand,
  soupault,
}:
let
  eval = lib.evalModules { modules = [ (import ../src/module.nix soupault) ]; };
  optionsDoc = nixosOptionsDoc { options = lib.removeAttrs eval.options [ "_module" ]; };
  pygments = lib.getExe python314Packages.pygments;
in
buildSoupaultSite {
  name = "soupault-nix-docs";
  src = runCommand "soupault-nix-docs-source" { } ''
    mkdir "$out"
    cp ${../README.md} "$out/index.md"
    cp ${optionsDoc.optionsCommonMark} "$out/options.md"
    ${pygments} -S default -f html > "$out/highlight.css"
  '';
  config = {
    settings = {
      site_dir = ".";
      default_content_selector = "main";
      default_template_file = ./template.html;
      markdown_smart_punctuation = false;
    };
    widgets.absolute = {
      widget = "absolute_links";
      prefix = "https://github.com/wbadart/soupault-nix/tree/main";
      exclude_target_regex = "^(https://|/soupault-nix/)";
    };
    widgets.highlight = {
      widget = "preprocess_element";
      selector = ''*[class^="language-"]'';
      command = ''${pygments} -f html -O nowrap -l "''${ATTR_CLASS#language-}"'';
    };
  };
}
