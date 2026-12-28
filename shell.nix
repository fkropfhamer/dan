{ pkgs ? import ./nixpkgs.nix }:

pkgs.mkShellNoCC {
  packages = with pkgs; [ typst hugo jq gnumake woff2 ];

  # Only these fonts are used; system fonts are ignored for reproducibility.
  TYPST_FONT_PATHS = "${pkgs.gyre-fonts}/share/fonts";
  TYPST_IGNORE_SYSTEM_FONTS = "true";

  # The website uses a similar typeface that renders cleanly at screen sizes.
  WEB_FONT_DIR = "${pkgs.liberation_ttf}/share/fonts/truetype";
}
