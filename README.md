# soupault-nix

Build [Soupault] sites with [Nix].

[Soupault]: https://soupault.net/
[Nix]: https://nixos.org/

```nix
let
  inherit
    (import (builtins.fetchGit "https://github.com/wbadart/soupault-nix") { })
    buildSoupaultSite;
in
buildSoupaultSite {
  name = "my-site";
  src = ./.;
  config = {
    # ...
  };
}
```

<details>
<summary> Or with Flakes:</summary>

Roughly:

```nix
inputs.soupault-nix = {
  url = "github:wbadart/soupault-nix";
  flake = false;
};

outputs =
  let
    inherit (import inputs.soupault-nix { inherit pkgs; }) buildSoupaultSite;
  in
  {
    packages.${system}.my-site = buildSoupaultSite {
      name = "my-site";
      src = ./.;
      config = {
      };
    };
  }
```
</details>

The `config` attribute is a module corresponding to [`soupault.toml`][config]. See
[`./options.md`][opts] for details.

[config]: https://soupault.net/reference-manual/#basic-configuration
[opts]: ./options.md
