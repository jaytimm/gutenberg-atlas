# Source versions

Frozen for the 2026-10-24 Gutenberg Atlas release (v1.0.0); v1.1.0 adds the
Wikidata language snapshot below.

## Project Gutenberg

- Local catalog: `data-raw/pg_catalog.csv`
- Source: Project Gutenberg RDF catalog extraction
- Local snapshot written: 2026-10-20
- Catalog records: 79,634
- SHA-256:
  `3d402f23786a990140d990fe6946c3575b2fcdd7cffb31fd47769a78663d8c73`

## HathiTrust

- Local filtered snapshot: `data-raw/hathi_eng_books.tsv`
- Upstream file: `hathi_full_20261001`
- Filter: English (`eng`) books (`BK`), retaining HathiTrust ID, title,
  imprint, rights date, and author
- Filtered records: 6,483,677
- SHA-256:
  `9a1824ef6906f655052a7ac3212c438d5fc9777bfbdd27f34eb8366b8f4fbbb4`

## Wikidata

- Retrieved: 2026-10-21
- Endpoint: `https://query.wikidata.org/sparql`
- Linkage: Project Gutenberg agent ID (P1938)
- Entity constraint: human (P31=Q5)
- Fields: gender (P21), country of citizenship (P27), birth (P569), death
  (P570)
- Resolved human agents: 9,493 of 15,741 queried
- Frozen result: `build/data/wikidata_authors.csv`
- SHA-256:
  `2cecbed1b925e358bbdbee6992fad429a041996c771a322de8572b12420c2e82`

Wikidata values are a dated snapshot of structured claims. Refreshing the
query can change coverage or values and therefore constitutes a new dataset
version.

## Wikidata language claims (v1.1.0)

- Retrieved: 2026-11-24
- Endpoint: `https://query.wikidata.org/sparql`
- Input: QIDs in `build/data/wikidata_authors.csv` (9,478)
- Fields: writing language (P6886), languages spoken, written or signed
  (P1412)
- QIDs with any language claim: 6,548
- Frozen result: `build/data/wikidata_languages.csv`
- SHA-256:
  `74bb6edcdd53820d5e0495b4607916904042f841646a2b6569e97ba446b4970d`

This is a separate, later snapshot. The v1.0.0 Wikidata fields above were not
re-queried.
