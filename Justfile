test: docs
    nix-build ./example --no-out-link

docs:
    nix-build -A docs

serve: docs
    d=$(mktemp -d) && ln -s "$PWD/result" "$d/soupault-nix" && python3 -m http.server -d "$d"

fmt:
    "$(nix-build -A fmt --no-out-link)/bin/treefmt"
