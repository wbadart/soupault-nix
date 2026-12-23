test: docs
    nix-build ./example --no-out-link

docs:
    nix-build -A docs

fmt:
    "$(nix-build -A fmt --no-out-link)/bin/treefmt"
