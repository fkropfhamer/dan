.PHONY: all serve docker clean

# Outside the Nix environment: nix-shell --run make
all:
	scripts/build.sh

# Preview at http://localhost:1313 (restart after changing a standard)
serve: all
	hugo server --source site --renderToMemory

# Same build without a local Nix installation; output also goes to public/
docker:
	docker build --output public .

clean:
	rm -rf build public
