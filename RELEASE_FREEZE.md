# Gutenberg Atlas release freeze

Version 1.1.0, released 2026-11-30 (adds `creator_role`,
Wikidata language claims, and the `likely_translation` screen; rows and all
version 1.0.0 values are unchanged)

## Dataset

- Eligible English single-creator books: 38,550
- Released books: 21,296
- Linked authors: 7,383
- Publication-year range: 1700–2004 (median 1901)
- Gender coverage: 99.5%
- Country-of-citizenship coverage: 89.1%
- PG/Wikidata birth-year conflicts flagged: 750
- Books with a `date_flag` (less reliable `ht_year`): 7,509 (35.3%)
- Creator roles: 20,845 author; 328 editor; 64 compiler; 28 translator; 31
  other labeled roles
- Wikidata language-claim coverage: 17,437 books (81.9%)
- `likely_translation`: 406 TRUE (1.9%); 19,450 FALSE; 1,440 unscreened

## Validation

- Sourced stratified random sample: 200 books
- Reference years resolved: 199; one composite edition unresolved
- Weighted publication-year accuracy within ±1 year:
  **87.4% [82.7, 92.1]**
- Weighted publication-year accuracy within ±5 years:
  **92.0% [88.2, 95.9]**
- The 1925+ stratum is retained in the release and weighted estimate; its
  unweighted accuracy was 62.5% (10/16).
- Author fields are reported as Wikidata claims. Coverage and PG/Wikidata
  lifespan agreement are reported; independent author-field accuracy is not
  claimed.

## Frozen artifacts

| File | Logical rows | SHA-256 |
|---|---:|---|
| `build/data/release.csv` | 21,296 | `b843c78c64136f347c7ac2f01c4cba6bcfaa8830049161f206aadc6552d5525d` |
| `build/data/unverified_candidates.csv` | 17,254 | `c3d4b6e2ecca4083ac8c49614e82af8aa3ea98e4ad4ecb2f97cce22257c23787` |
| `build/data/funnel.csv` | 7 | `4bdf718f251d56bd87ffc6f04b2fdd624c8295a92a6aacdf21cad66d6396c47d` |
| `build/data/release_summary.csv` | 8 | `ed332a74353f016e04bd35af768621334dbff7241e18dfd2a22bd623e291e4d7` |
| `build/data/author_metadata_summary.csv` | 16 | `5084cfb923a9933c18cfe4734f1e6171d414b3ca27b30387498599e2906715c8` |
| `build/data/date_validation_summary.csv` | 7 | `11954b6009ab438c8ef482c3a6005d8ba03f9608f535387e78029ff11f70621a` |
| `build/data/validation_sourced.csv` | 200 | `46e21f9bfeb3178b4415b9ec2563a9d30ca32fe9ab70a8f54fa4a22e9ed1ad3d` |
| `build/country_map.csv` | 174 | `f90b3c930b1965600f250264f5a13e4aac5e8b4df7055fb4e949970b5a006a2a` |
| `build/data/validation_evidence.csv` | 200 | `46a60305c2fdae7cc15f50a818cff2ab2f2990f4f58c57b2106efddc6923349c` |
| `build/data/wikidata_languages.csv` | 6,548 | `74bb6edcdd53820d5e0495b4607916904042f841646a2b6569e97ba446b4970d` |

The canonical release is generated uniformly. The manually sourced
validation sample evaluates the pipeline and does not patch production rows.
