# Full build, step 13b: language claims for every resolved Wikidata person.
# Pulls writing language (P6886) and languages spoken, written or signed
# (P1412). Values are kept as recorded; step 14 derives likely_translation.
# Added in v1.1.0 (separate snapshot; see SOURCE_VERSIONS.md).
# Run from build/: /usr/bin/Rscript 13b-wikidata-languages.R

suppressPackageStartupMessages({library(data.table); library(jsonlite)})

wd <- fread("data/wikidata_authors.csv", colClasses = list(character = "agent"))
ids <- sort(unique(wd[grepl("^Q[0-9]+$", qid), qid]))
cat(sprintf("Unique QIDs to query: %d\n", length(ids)))

batch_size <- 300L
batches <- split(ids, ceiling(seq_along(ids) / batch_size))
out_list <- vector("list", length(batches))

for (bi in seq_along(batches)) {
  q <- paste0(
    "SELECT ?item ?prop ?langLabel WHERE { ",
    "VALUES ?item { ", paste0("wd:", batches[[bi]], collapse = " "), " } ",
    "{ ?item wdt:P6886 ?lang . BIND(\"P6886\" AS ?prop) } UNION ",
    "{ ?item wdt:P1412 ?lang . BIND(\"P1412\" AS ?prop) } ",
    "SERVICE wikibase:label { bd:serviceParam wikibase:language \"en\". } }"
  )
  tmp <- tempfile(fileext = ".json")
  for (attempt in 1:3) {
    status <- system2("curl", c("-s", "--max-time", "120",
      "https://query.wikidata.org/sparql",
      "--data-urlencode", shQuote(paste0("query=", q)),
      "-H", shQuote("Accept: application/sparql-results+json"),
      "-H", shQuote("User-Agent: Gutenberg-Atlas-build/0.1"),
      "-o", tmp))
    ok <- status == 0L && file.size(tmp) > 0 &&
      !inherits(try(res <- fromJSON(tmp, simplifyVector = TRUE), silent = TRUE),
                "try-error")
    if (ok) break
    cat(sprintf("  batch %d attempt %d failed; backing off\n", bi, attempt))
    Sys.sleep(10 * attempt)
  }
  if (!ok) stop("SPARQL batch ", bi, " failed repeatedly.")
  b <- res$results$bindings
  if (length(b) && !is.null(b$item)) {
    out_list[[bi]] <- data.table(
      qid = basename(b$item$value),
      prop = b$prop$value,
      language = b$langLabel$value
    )
  }
  cat(sprintf("  batch %d/%d done (%d rows)\n", bi, length(batches),
              if (is.null(out_list[[bi]])) 0L else nrow(out_list[[bi]])))
  Sys.sleep(1.5)
}

lang <- unique(rbindlist(out_list))
collapse <- function(x) paste(sort(unique(x)), collapse = "; ")
lang <- lang[, .(
  wd_writing_language = collapse(language[prop == "P6886"]),
  wd_languages_spoken = collapse(language[prop == "P1412"])
), qid]
fwrite(lang[order(qid)], "data/wikidata_languages.csv")
cat(sprintf("\nQIDs with any language claim: %d of %d (%.0f%%)\n",
            nrow(lang), length(ids), 100 * nrow(lang) / length(ids)))
