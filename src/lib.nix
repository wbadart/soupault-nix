{ lib }:
let
  inherit (lib) types;

  after = marker: s: builtins.elemAt (lib.splitString marker s) 1;
  before = marker: s: builtins.head (lib.splitString marker s);

  # Map each key to the comment block above it.
  step =
    state: line:
    let
      key = builtins.match " *#?([a-z_]+) = .*" line;
      comment = builtins.match " *# ?(.*)" line;
      name = builtins.head key;
    in
    if key != null then
      state
      // {
        used = true;
        docs = state.docs // {
          ${name} = lib.concatStringsSep "\n" state.doc;
        };
      }
    else if comment != null then
      # A comment following a key starts a new block.
      state
      // {
        used = false;
        doc = lib.optionals (!state.used) state.doc ++ comment;
      }
    else if lib.hasPrefix "[" line then
      state // { doc = [ ]; }
    else if line == "" && !state.used && state.doc != [ ] then
      state // { doc = state.doc ++ [ "" ]; }
    else
      state;

  typeOf =
    v:
    if builtins.isBool v then
      types.bool
    else if builtins.isInt v then
      types.int
    else if builtins.isString v then
      types.either types.str types.path
    else if builtins.isList v then
      types.listOf (typeOf (builtins.head v))
    else
      throw "unsupported TOML value";
in
{
  inherit
    after
    before
    step
    typeOf
    ;
}
