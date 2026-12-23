soupault:
{ lib, ... }:
let
  inherit (lib) mkOption types;
  inherit (import ./lib.nix { inherit lib; })
    after
    before
    step
    typeOf
    ;

  source = builtins.readFile "${soupault.src}/src/project_init.ml";
  template = before "|}" (after "let make_default_config settings = Printf.sprintf {|" source);

  # Fill the three "%s" placeholders, in order.
  parts = lib.splitString ''"%s"'' template;
  values =
    map builtins.toJSON [
      soupault.version
      "site"
      "build"
    ]
    ++ [ "" ];
  defaults = (fromTOML (lib.concatStrings (lib.zipListsWith (a: b: a + b) parts values))).settings;

  docs =
    (builtins.foldl' step {
      doc = [ ];
      used = false;
      docs = { };
    } (lib.splitString "\n" template)).docs;
in
{
  options.settings = mkOption {
    default = { };
    description = "Soupault settings (corresponds to soupault.{toml,conf})";
    type = types.submodule {
      freeformType = types.attrsOf types.anything;
      options =
        lib.mapAttrs (
          n: v:
          mkOption {
            type = typeOf v;
            default = v;
            description = docs.${n};
          }
        ) defaults
        // {
          site_url = mkOption {
            type = types.nullOr types.str;
            default = null;
            description = docs.site_url;
          };
        };
    };
  };
  options.preprocessors = mkOption {
    type = types.attrsOf types.str;
    default = { };
    description = "Preprocessor configuration";
  };
  options.widgets = mkOption {
    type = types.attrsOf (types.attrsOf types.anything);
    default = { };
    description = "Widget configuration";
  };
}
