test:
    nix-build ./example --no-out-link

docs:
    mkdir -p docs
    cat "$(nix-build -A docs.optionsCommonMark --no-out-link)" > docs/options.md

fmt:
    "$(nix-build -A fmt --no-out-link)/bin/treefmt"
