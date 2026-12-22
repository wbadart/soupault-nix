{
  lib,
  stdenvNoCC,
  symlinkJoin,
  runCommand,
  soupault,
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
          (import ./module.nix soupault)
          prev.config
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
      '';
      installPhase = ''
        mv ${soupaultCfg.settings.build_dir} "$out"
      '';
    };
}
