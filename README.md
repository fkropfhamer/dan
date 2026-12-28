<img src="assets/logo.svg" alt="DAN" height="80">

# DAN – Deutsche Alltags-Norm

Satirical German standards sheets for everyday annoyances: handshakes, punctuality, podcasts, PDFs and media “studies”. Written in Typst, built into accessible PDFs, and published as a searchable website with a JSON API.

> **Dies ist Satire.** Die DAN ist kein Normenwerk und steht in keiner Verbindung zum DIN Deutsches Institut für Normung e. V. oder zu einer anderen Normungsorganisation.
>
> *This is satire. It is not affiliated with DIN or any other standards body.*

The standards and the website are in German; code, comments and this README are in English.

## Published standards

| Number | Subject |
|---|---|
| [DAN 0000](norms/DAN_0000.typ) | Passwords: universal password, complexity and sticky notes |
| [DAN 0042](norms/DAN_0042.typ) | Media “studies”: warning notices and lower thirds |
| [DAN 0820](norms/DAN_0820.typ) | Drafting a DAN: need for regulation, structure and adoption |
| [DAN 1905](norms/DAN_1905.typ) | Punctuality: time classes, buffers and excuses |
| [DAN 3200](norms/DAN_3200.typ) | PDF hygiene: bookmarks and searchable text |
| [DAN 4208](norms/DAN_4208.typ) | Podcasts: intelligibility for those not present |
| [DAN 5008-B](norms/DAN_5008-B.typ) | Greetings: handshake, latency and “Mahlzeit” |

Planned standards are listed in the [work programme](site/data/work_programme.yaml).

## Build

With Nix:

```sh
nix-shell --run make          # output in public/
nix-shell --run "make serve"  # preview at http://localhost:1313
```

With Docker:

```sh
docker build --output public .
```

[`nixpkgs.nix`](nixpkgs.nix) pins all tools, so local builds, Docker and CI use the same versions.

## Layout

| Path | Contents |
|---|---|
| `norms/` | the standards, one file per number |
| `templates/dan_template.typ` | document template, validates the header fields |
| `templates/standard_template.typ` | starter file for new standards |
| `scripts/build.sh` | reads metadata, builds PDFs and HTML full text, writes `norms.json`, runs Hugo |
| `site/content/` | descriptive pages (Markdown) |
| `site/` | the rest of the Hugo website |

## Data

`norms.json` is served next to the home page. Header fields keep the German names used in the source files (`norm-id`, `ausgabe`, `klassifikation`, `titel-de`, …). Generated fields are in English (`pages`, `url`, `pdf`, `preview`).

## Deployment

The [GitHub Action](.github/workflows/build.yml) builds every pull request and publishes `main` to GitHub Pages. One-time setup: under *Settings → Pages*, choose *GitHub Actions* as the source.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) (in German, in the appropriate tone).

## License

[MIT](LICENSE), for both the code and the texts of the standards.
