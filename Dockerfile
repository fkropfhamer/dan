# Build without local Nix: docker build --output public .
# Preview in the browser: docker build --target preview -t dan . && docker run --rm -p 8080:80 dan
FROM docker.io/nixos/nix:2.36.1 AS build
WORKDIR /dan
COPY nixpkgs.nix shell.nix ./
RUN nix-shell --run true
COPY . .
ARG BASE_URL=http://localhost:8080/
ARG REPO_URL=
RUN BASE_URL="$BASE_URL" REPO_URL="$REPO_URL" nix-shell --run "bash scripts/build.sh"

FROM docker.io/library/nginx:stable-alpine AS preview
COPY --from=build /dan/public /usr/share/nginx/html

FROM scratch
COPY --from=build /dan/public /
