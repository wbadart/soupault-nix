# soupault-nix

Build [Soupault] sites with [Nix].

```nix
let
  inherit
    (import (fetchGit "https://github.com/wbadart/soupault-nix") { })
    buildSoupaultSite;
in
buildSoupaultSite {
  name = "my-site";
  src = ./.;
  # config = { ... };
}
```

<details>
<summary>With npins</summary>

```shell
npins add github wbadart soupault-nix --branch main
```

```nix
let
  inherit (import ./npins) soupault-nix;
  inherit (import soupault-nix { }) buildSoupaultSite;
in
buildSoupaultSite {
  name = "my-site";
  src = ./.;
  # config = { ... };
}
```

Same idea for `niv`.

</details>

<details>
<summary>With Flakes</summary>

Roughly:

```nix
{
  inputs.soupault-nix = {
    url = "github:wbadart/soupault-nix";
    flake = false;
  };

  outputs =
    inputs:
    let
      inherit
        (import inputs.soupault-nix { inherit pkgs; })
        buildSoupaultSite;
    in
    {
      packages.${system}.my-site = buildSoupaultSite {
        name = "my-site";
        src = ./.;
        # config = { };
      };
    };
}
```

</details>

I made this because Nix, and specifically [Nix modules], nullify the two pain points that
have [kept me off][blog] Soupault in the past:

1. the (non-)programmability/modularity of TOML, and
1. wrangling the external programs Soupault is designed to orchestrate.

The `config` argument to `buildSoupaultSite` is a module (see [`./docs/options.md`][opts],
and the "Basic configuration" [section][config] of the Soupault manual), meaning that
besides being a real program with the full power of the [Nix expression language] behind
it, it can be decomposed into specific areas of concern, and tap directly into nixpkgs as
needed, e.g.:

```nix
buildSoupaultSite {
  name = "my-site";
  src = ./.;
  config = { lib, pkgs, ... }: {
    imports = [
      ./math-rendering.nix
    ];
    preprocessors.md = lib.getExe pkgs.cmark;
    settings.verbose = true;
  };
}
```

See also [`./example`][ex], especially [`./example/package.nix`][ex-pkg] for a working
example site.

[blog]: https://willbadart.com/posts/2025-11-05-astro/
[config]: https://soupault.net/reference-manual/#basic-configuration
[ex]: ./example
[ex-pkg]: ./example/package.nix
[nix]: https://nixos.org/
[nix expression language]: https://nix.dev/manual/nix/2.35/language/index.html
[nix modules]: https://nix.dev/tutorials/module-system/
[opts]: ./docs/options.md
[soupault]: https://soupault.net/
