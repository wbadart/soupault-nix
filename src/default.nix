{
  lib,
  pkgs,
  runCommand,
  soupault,
  stdenvNoCC,
  symlinkJoin,
  writers,
}:
lib.customisation.extendMkDerivation {
  constructDrv = stdenvNoCC.mkDerivation;
  excludeDrvArgNames = [ "config" ];
  extendDrvArgs =
    final: prev:
    let
      soupaultEval = lib.evalModules {
        modules = [
          { _module.args.pkgs = lib.mkDefault pkgs; }
          (import ./module.nix soupault)
          (prev.config or { })
        ];
      };
      soupaultCfg = soupaultEval.config;
      # Unset options are null, which TOML cannot represent.
      toml = lib.filterAttrsRecursive (_: v: v != null) soupaultCfg;
    in
    {
      src = symlinkJoin {
        name = "${final.name}-src";
        paths = [
          prev.src
          (runCommand "soupault.toml" { } ''
            mkdir "$out"
            cp ${writers.writeTOML "soupault.toml" toml} "$out/soupault.toml"
          '')
        ];
      };
      nativeBuildInputs = [ soupault ];
      buildPhase = ''
        soupault
        cat ${soupaultCfg.settings.build_dir}/index.html
      '';
      installPhase = ''
        mv ${soupaultCfg.settings.build_dir} "$out"
      '';
    };
}
