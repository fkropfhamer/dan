# Pinned nixpkgs revision (nixos-26.11), so that local builds, Docker and CI
# all use exactly the same tools.
import (builtins.fetchTarball {
  url = "https://github.com/NixOS/nixpkgs/archive/c0e0185d28c3e3e945c9a937dc59cc1f7ea5c684.tar.gz";
  sha256 = "0vf4svhdl1by6hpk9l6iii5zz5p0llk8bavrna4g32lrmaajrdj2";
}) { }
