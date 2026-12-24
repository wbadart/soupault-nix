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
    cp ${./style.css} "$out/style.css"
    ${pygments} -S default -f html > "$out/highlight.css"
  '';
  config = {
    settings = {
      site_dir = ".";
      default_content_selector = "main";
      default_template_file = ./template.html;
      markdown_smart_punctuation = false;
    };
    widgets.highlight = {
      widget = "preprocess_element";
      selector = ''*[class^="language-"]'';
      command = ''${pygments} -f html -O nowrap -l "''${ATTR_CLASS#language-}"'';
    };
    widgets.relativize = {
      after = "absolutize";
      widget = "relative_links";
    };
    widgets.absolutize = {
      widget = "absolute_links";
      only_target_regex = "^\./";
      prefix = "https://github.com/wbadart/soupault-nix/tree/main";
    };
  };
}
