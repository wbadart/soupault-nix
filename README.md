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
  sources = import ./npins;
  pkgs = import sources.nixpkgs { };
  inherit
    (import sources.soupault-nix { inherit pkgs; })
    buildSoupaultSite;
in
buildSoupaultSite {
  name = "my-site";
  src = ./.;
  # config = { ... };
}
```

Same idea for `niv`. You can pass an empty attrset to `soupault-nix`, and it will use its
own default nixpkgs (see [`./default.nix`](./default.nix)).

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

The `config` argument to `buildSoupaultSite` is a module (see [the options
reference][opts] and the [_"Basic configuration"_ section][config] of the Soupault
manual). This means that besides being a real program with the full power of the [Nix
expression language][nix expression language] behind it, your site config can be
decomposed into specific areas of concern, and tap directly into nixpkgs as needed, e.g.:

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

See [`./docs/package.nix`][docs/package] for a working example.

[blog]: https://willbadart.com/posts/2025-11-05-astro/
[config]: https://soupault.net/reference-manual/#basic-configuration
[docs/package]: ./docs/package.nix
[nix]: https://nixos.org/
[nix expression language]: https://nix.dev/manual/nix/2.35/language/index.html
[nix modules]: https://nix.dev/tutorials/module-system/
[opts]: https://wbadart.github.io/soupault-nix/options/
[soupault]: https://soupault.net/
