# Gutenberg Atlas

Publication-year and author metadata that turn the English-language Project
Gutenberg collection into a dated, author-based corpus.

Gutenberg Atlas links 21,296 English single-creator Project Gutenberg books to
an estimated publication year (from HathiTrust bibliographic records)
and to Wikidata author claims (gender, country of citizenship, birth and death
years) for 7,383 linked people. Publication years run from 1700 to 2004. Citizenship
is also mapped to present-day states (`citizenship_modern`). No book texts are
redistributed.

The single-creator catalog filter retains books credited only to an editor,
translator, or other contributor. `creator_role` makes those cases directly
filterable. Most translations credit only the original author, so
`likely_translation` combines Wikidata language claims (`wd_languages`) with
citizenship to mark 406 books (1.9%) whose linked person probably did not
write the English text; 1,440 books cannot be screened. Flags describe the
records; they do not remove them.

**Dataset DOI:** <https://doi.org/10.5281/zenodo.24691389>

Version 1.1.0 adds contributor roles, Wikidata language claims, and a derived
translation screen. It retains the same 21,296 rows and all values released
in version 1.0.0.

## The release

| File | Contents |
|---|---|
| `build/data/release.csv` | Canonical dataset: one row per released PG book (21,296 rows). |
| `build/data/unverified_candidates.csv` | Eligible books not released, with an exclusion `decision`. |
| `build/data/funnel.csv` | Counts by release/exclusion decision. |
| `build/data/release_summary.csv` | Compact release counts and coverage. |
| `build/data/author_metadata_summary.csv` | Wikidata coverage and PG/Wikidata linkage diagnostics. |
| `build/data/wikidata_languages.csv` | Frozen Wikidata writing and spoken-language claims used by the translation screen. |
| `build/data/date_validation_summary.csv` | Publication-year accuracy from the validation sample. |
| `build/data/validation_sourced.csv` | Sourced first-publication years for the 200-book validation sample. |

Fields are defined in [`DATA_DICTIONARY.md`](DATA_DICTIONARY.md). File
checksums for the frozen release are in
[`RELEASE_FREEZE.md`](RELEASE_FREEZE.md); upstream source snapshots are in
[`SOURCE_VERSIONS.md`](SOURCE_VERSIONS.md).

## Quality in brief

- Publication year (`ht_year`) is within one year of the sourced reference
  year for an estimated **87.4%** of released books
  (95% CI 82.7–92.1), from a stratified random sample (199 books judged),
  weighted to the full release. Estimated accuracy within five years is
  **92.0%** (95% CI 88.2–95.9).
- Accuracy was lower among the 16 sampled books dated 1925 or later (10
  correct); these records remain in the release.
- `date_flag` marks less reliable years (uncertain imprint, multi-volume
  title, one or more than 20 HathiTrust candidates): 35% of the release.
  Flagged books were correct for 80% of sampled cases, unflagged for 90%.
- Author fields are raw Wikidata claims. Coverage and PG/Wikidata lifespan
  agreement are reported; their accuracy is not independently validated.
- `creator_role` distinguishes catalog authors from labeled editors,
  translators, compilers, and other contributors. `likely_translation` is a
  screening aid, not an exhaustive classification.

See the [paper](paper/gutenberg-atlas.pdf) and
[supplementary materials](analysis/supplement.pdf) for details.

## Repository layout

```
build/       Pipeline scripts 10–19 and their outputs (build/data/)
analysis/    Descriptive analysis and supplementary materials
paper/       Data-paper manuscript and bibliography
data-raw/    Project Gutenberg catalog snapshot (HathiTrust snapshot not tracked)
```

## Rebuilding

Scripts run from `build/` in numeric order:

| Step | Script | Does |
|---|---|---|
| 10 | `10-eligible.R` | Eligible pool of English single-creator PG books |
| 11 | `11-agents.py` | PG agent IDs from the PG RDF catalog |
| 12 | `12-match-full.R` | Title/author matching against HathiTrust |
| 13 | `13-wikidata-full.R` | Wikidata author claims via P1938 (network) |
| 13b | `13b-wikidata-languages.R` | Wikidata language claims P6886/P1412 (network; v1.1.0) |
| 14 | `14-decide.R` | Decision rules; release and funnel files |
| 15 | `15-validation-sample.R` | Seeded stratified validation sample |
| 16 | `16-validation-report.R` | Weighted date accuracy |
| 17–18 | `17-gather-evidence.py`, `18-match-wikidata-works.py` | Evidence gathering and cross-checks for validation (network) |
| 19 | `19-author-metadata-report.R` | Author linkage and coverage audit |
| 20 | `20-validation-evidence.R` | Validation source classes and sensitivity estimates |

Inputs not included in this repository:

- `data-raw/hathi_eng_books.tsv` (1.2 GB): English (`eng`) book (`BK`) records
  filtered from the HathiTrust Hathifile `hathi_full_20261001`. Download from
  <https://www.hathitrust.org/member-libraries/resources-for-librarians/data-resources/hathifiles/>;
  the filter and checksum are in `SOURCE_VERSIONS.md`.
- The Project Gutenberg RDF catalog
  (<https://www.gutenberg.org/cache/epub/feeds/rdf-files.tar.bz2>), extracted
  to `~/.cache/pg-rdf/` for step 11.

Without the HathiTrust extract, the release can be rebuilt from step 14 using
the frozen `build/data/matches_full.csv`, `agents.csv`, and
`wikidata_authors.csv`, together with `wikidata_languages.csv`; this
reproduces the checksums in `RELEASE_FREEZE.md`.
HathiTrust publishes new full Hathifiles monthly, so the exact upstream file
may not remain available.

Wikidata queries (step 13) return current values; re-running them produces a
new dataset version rather than reproducing the frozen snapshot.

Rendering the manuscript and supplement uses a shared preprint style
(`../../preprint-style/`) that is not part of this repository.

### Software

R (≥ 4.4) with `data.table` and `jsonlite`; reports additionally use `knitr`,
`rmarkdown`, `kableExtra`, `ggplot2`, and `scales`. Python 3 standard library
for steps 11, 17, and 18.

## License

Data (`build/data/`, `data-raw/pg_catalog.csv`): CC BY 4.0
([`LICENSE-DATA`](LICENSE-DATA)). Code: MIT ([`LICENSE`](LICENSE)). Wikidata
content is CC0; HathiTrust bibliographic metadata and Project Gutenberg
catalog metadata are used under their respective terms.

## Citation

See [`CITATION.cff`](CITATION.cff).
