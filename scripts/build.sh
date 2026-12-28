#!/usr/bin/env bash
# Typesets all standards and generates public/ (website, PDFs, norms.json).
#
#   BASE_URL  address of the website, e.g. https://name.github.io/dan/
#   REPO_URL  address of the repository (optional, used for links on the website)
set -euo pipefail
cd "$(dirname "$0")/.."

export BASE_URL="${BASE_URL:-http://localhost:1313/}"
BASE_URL="${BASE_URL%/}/"
REPO_URL="${REPO_URL:-}"

rm -rf build public
mkdir -p build/meta build/data build/static/{pdf,preview,fonts}

build_standard() {
  set -euo pipefail
  local source="$1" name expected
  name="$(basename "$source" .typ)"

  typst eval --root . --in "$source" 'query(<dan-meta>).first().value' > "build/meta/$name.json"

  expected="$(jq -r '."norm-id" | gsub(" "; "_")' "build/meta/$name.json")"
  if [[ "$expected" != "$name" ]]; then
    echo "ERROR: $source declares ${expected/_/ } and must be named norms/$expected.typ" >&2
    return 1
  fi

  # PDF/UA-1: refuse to publish PDFs that are not accessible (see DAN 3200).
  typst compile --root . --pdf-standard ua-1 "$source" "build/static/pdf/$name.pdf"
  typst compile --root . --pages 1 --ppi 110 "$source" "build/static/preview/$name.png"
  echo "built ${name/_/ }"
}
export -f build_standard

printf '%s\0' norms/*.typ | xargs -0 -P 4 -I{} bash -c 'build_standard "$1"' _ {}

jq -s --arg base "$BASE_URL" '
  {
    notice: "Satire. Keine echten Normen, kein Bezug zu DIN e. V.",
    publisher: "Ausschuss für zwischenmenschliche Ordnung (AzO)",
    count: length,
    standards: (sort_by(."norm-id") | map(
      (."norm-id" | gsub(" "; "_")) as $file
      | . + {
          url: ($base + "normen/" + ($file | ascii_downcase | gsub("_"; "-")) + "/"),
          pdf: ($base + "pdf/" + $file + ".pdf"),
          preview: ($base + "preview/" + $file + ".png")
        }
    ))
  }' build/meta/*.json > build/data/norms.json
cp build/data/norms.json build/static/norms.json

# TeX Gyre Heros loses its i-dots at small screen sizes, so the website uses
# Liberation Sans instead.
for style in Regular Bold; do
  install -m 644 "$WEB_FONT_DIR/LiberationSans-$style.ttf" build/
  woff2_compress "build/LiberationSans-$style.ttf" 2> /dev/null
  mv "build/LiberationSans-$style.woff2" build/static/fonts/
done

HUGO_PARAMS_REPO="$REPO_URL" hugo --source site --destination ../public \
  --baseURL "$BASE_URL" --panicOnWarning

echo "done: $(jq .count public/norms.json) standards in public/"
