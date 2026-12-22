test:
	nix-build ./example --no-out-link

docs:
	mkdir -p docs
	cat "$(nix-build -A docs.optionsCommonMark --no-out-link)" > docs/options.md
