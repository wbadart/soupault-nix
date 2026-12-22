.PHONY: test
test:
	nix-build ./example-site --no-out-link

.PHONY: doc
doc: options.md

options.md:
	cp "$$(nix-build -A docs.optionsCommonMark --no-out-link)" "$@"
