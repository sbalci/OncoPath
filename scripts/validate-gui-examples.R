#!/usr/bin/env Rscript
# From the OncoPath source root:
#   Rscript --vanilla scripts/validate-gui-examples.R [--strict] [path/to/OncoPath.jmo]
# Offline checks of pinned dependencies and saved teaching examples. Run jamovi separately to test live recalculation.
# --strict also requires AC1, PABAK, no case-order trend and both reader populations.
args <- commandArgs(trailingOnly = TRUE)
strict <- "--strict" %in% args
args <- args[args != "--strict"]
if (length(args) > 1L || !file.exists("jamovi/0000.yaml")) {
  stop("Run from the OncoPath source root with at most one .jmo path.", call. = FALSE)
}
packages <- c("jmvcore", "RProtoBuf", "zip", "digest", "jsonlite", "yaml", "png")
missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) stop("Missing R packages: ", paste(missing, collapse = ", "))
RProtoBuf::readProtoFiles(system.file("jamovi.proto", package = "jmvcore"))
response <- RProtoBuf::P("jamovi.coms.AnalysisResponse")
status <- RProtoBuf::P("jamovi.coms.AnalysisStatus")
complete <- status$ANALYSIS_COMPLETE
other <- RProtoBuf::P("jamovi.coms.AnalysisOption.Other")

# Keep the lesson, required cached outputs and defining settings together.
book <- function(name, rows, lesson, ...) {
  list(name = name, rows = rows, lesson = lesson, analyses = list(...))
}
setup <- function(heading, plots, tables, ..., preferred = list()) {
  list(heading = heading, plots = plots, tables = tables, options = list(...),
       preferred = preferred)
}
swim <- function(...) setup(..., patientID = "PatientID", startTime = "StartTime",
                            endTime = "EndTime", responseVar = "Response", timeUnit = "months",
                            responseAnalysis = TRUE, personTimeAnalysis = TRUE)
meta <- function(...) setup(..., study = "study", true_positives = "true_positives",
                            false_positives = "false_positives", true_negatives = "true_negatives",
                            false_negatives = "false_negatives", bivariate_analysis = TRUE,
                            forest_plot = TRUE, sroc_plot = TRUE)
ihc <- function(...) setup(..., biopsy1 = "biopsy1", biopsy2 = "biopsy2", biopsy3 = "biopsy3",
                           biopsy4 = "biopsy4", bias_margin = 5, showReportSentences = TRUE)
reader <- function(heading, tables, ...) {
  setup(heading, character(), c("readerSettings", "readerDataSummary",
                                "readerAccuracyTable", "cutoffAgreementTable", tables),
        caseID = "case_id", readerCluster = "patient_id", referenceStandard = "reference",
        referencePositive = "Present", referenceNegative = "Absent", referenceType = "disease",
        readerIntervals = TRUE, readerBootstrap = TRUE, bootstrapSamples = 500,
        seed = 42, referenceAccuracy = TRUE, ...)
}
examples <- list(
  waterfall_percentage_basic = book("waterfall", 20, c("PT07", "PT17", "7/20", "16/20"),
    setup("Percentage change", "waterfallplot", c("summaryTable", "groupComparisonTable"),
          patientID = "PatientID", responseVar = "Response", groupVar = "Treatment",
          inputType = "percentage", showCategoryLabels = TRUE, showConfidenceIntervals = TRUE)),
  waterfall_raw_longitudinal = book("waterfall", 60, c("PT15", "31.2", "12/15", "nadir"),
    setup("Raw measurements", c("waterfallplot", "spiderplot"), "responseDurationTable",
          patientID = "PatientID", responseVar = "Measurement", timeVar = "Time",
          inputType = "raw", measurementUnit = "mm", timeUnitLabel = "months",
          showSpiderPlot = TRUE, showResponseDuration = TRUE, showMedian = TRUE,
          showConfidenceIntervals = TRUE)),
  swimmerplot_sample = book("swimmerplot", 20, c("19.5", "23 months", "11/20", "FollowUpStatus"),
    swim("Milestones", "plot", c("summary", "milestoneTable"), censorVar = NULL,
         milestone1Date = "Surgery", milestone2Date = "TreatmentStart",
         milestone3Date = "ResponseAssessment", milestone4Date = "Progression",
         showGlossary = TRUE),
    swim("Event markers", "plot", c("summary", "eventMarkerTable"),
         censorVar = "FollowUpStatus", censorCoding = "yes_event", eventVar = "EventType",
         eventTimeVar = "EventTime", showEventMarkers = TRUE, showCopyReady = TRUE)),
  diagnosticmeta_test_categorical = book("diagnosticmeta", 20,
    c("imaging_modality", "prediction interval", "90%", "95%", "sparse-cell"),
    meta("Bivariate REML", c("forestplot", "srocplot", "funnelplot"),
         c("bivariateresults", "metaregression", "publicationbias"),
         method = "reml", confidence_level = 95, covariate = "imaging_modality",
         meta_regression = TRUE, publication_bias = TRUE, show_methodology = TRUE),
    meta("Fixed effects", c("forestplot", "srocplot"), "bivariateresults",
         method = "fixed", confidence_level = 90, covariate = NULL,
         meta_regression = FALSE, publication_bias = FALSE, show_analysis_summary = TRUE)),
  ihcheterogeneity_test = book("ihcheterogeneity", 50, c("biopsy4", "48", "5%", "90%"),
    ihc("Four biopsies", c("biopsyplot", "variabilityplot", "spatialplot"),
        c("samplingbiastable", "compartmentComparison"), wholesection = "wholesection",
        spatial_id = "spatial_id", compareCompartments = TRUE, showGlossary = TRUE),
    ihc("Comparison between regions", c("biopsyplot", "variabilityplot"), "samplingbiastable",
        wholesection = NULL, compareCompartments = FALSE, showSummary = TRUE)),
  pathagreement_clustering = book("pathagreement", 80, c("11/80", "EIN", "quadratic", "unweighted"),
    setup("Multi-reader", c("biasPlot", "diagnosticStyleDendrogram", "diagnosticStyleHeatmap",
          "diagnosticStyleCombined", "clusteringHeatmap", "clusterDendrogram", "silhouettePlot"),
          c("consensusTable", "diagnosticStyleTable", "krippTable", "raterBiasTable"),
          vars = LETTERS[1:12], caseID = "Case_ID", referenceStandard = "Reference",
          referenceType = "consensus", consensus = TRUE, consensus_method = "majority",
          show_consensus_table = TRUE, performClustering = TRUE, nStyleGroups = 3,
          bootstrap = TRUE,
          kripp = TRUE, krippMethod = "nominal", raterBiasAnalysis = TRUE,
          preferred = list(gwetAC = TRUE, pabak = TRUE, agreementTrendAnalysis = FALSE)),
    setup("Two readers", "pairwisePlot", c("kappaTable", "pairwiseTable"),
          vars = c("A", "B"), wght = "squared", pairwiseAnalysis = TRUE,
          showWeightedKappaGuide = TRUE, sft = TRUE)),
  ihc_reader_reproducibility = book("pathagreement", 180,
    c("45 to 55", "Moderate", "Indeterminate", "patient_id", "500"),
    reader("Numeric cutoff", character(), readerWorkflow = "numeric_cutoff",
           readerScores = paste0("score", 1:3), clinicalCutoff = "50",
           nearCutoffWidth = "5", positiveRule = "ge", preferred = list(readerPopulation = "both")),
    reader("Ordinal cutoff", "readerOriginalAgreement", readerWorkflow = "ordinal_cutoff",
           vars = paste0("grade", 1:3), wght = "squared", ordinalCutoff = "Moderate",
           nearCutoffLevels = "Weak;Moderate"),
    reader("Binary calls", "readerObservedAgreement", readerWorkflow = "binary",
           vars = paste0("call", 1:3), readerPositive = "Positive", readerNegative = "Negative",
           readerNondiagnostic = TRUE, readerNondiagnosticLevel = "Indeterminate",
           readerAllObservedAgreement = TRUE))
)

failures <- character()
check <- function(ok, message, optional = FALSE) {
  if (isTRUE(ok)) return(invisible(TRUE))
  if (optional && !strict) {
    cat("ADVISORY ", message, "\n", sep = "")
  } else {
    failures <<- c(failures, message)
    cat("FAIL ", message, "\n", sep = "")
  }
  invisible(FALSE)
}

# Read each member in memory, without extracting archive-provided paths. CRC-check
# every file in a supplied module but retain only the workbooks and manifests.
member <- function(path, name, size, crc) {
  con <- unz(path, name, open = "rb")
  on.exit(close(con))
  bytes <- readBin(con, "raw", size + 1)
  if (length(bytes) != size || digest::digest(bytes, "crc32", serialize = FALSE) != crc) {
    stop("Length or CRC mismatch in ", name)
  }
  bytes
}
archive <- function(path, keep = ".*") {
  contents <- zip::zip_list(path)
  if (!nrow(contents) || anyDuplicated(contents$filename)) stop("Empty or duplicate ZIP entries")
  files <- contents[contents$type == "file", ]
  crc <- format(files$crc32, width = 8)
  result <- list()
  for (i in seq_len(nrow(files))) {
    name <- files$filename[i]
    bytes <- member(path, name, files$uncompressed_size[i], crc[i])
    if (grepl(keep, name)) result[[name]] <- bytes
  }
  result
}

# Decode jamovi's typed option tree, including the Quill lesson under results//topText.
decode <- function(x) {
  values <- lapply(x$options, function(v) {
    if (v$has("c")) return(decode(v$c))
    if (v$has("s")) return(v$s)
    if (v$has("i")) return(v$i)
    if (v$has("d")) return(v$d)
    if (v$has("o") && v$o != other$NONE) return(v$o == other$`TRUE`)
    NULL
  })
  if (x$hasNames) {
    if (anyDuplicated(x$names) || length(values) != length(x$names)) stop("Invalid option names")
    names(values) <- x$names
  }
  values
}

check_analysis <- function(a, spec, tag, files, folder, columns) {
  opts <- decode(a$options)
  heading <- opts[["results//heading"]]
  check(length(heading) == 1L && startsWith(heading, spec$heading), paste(tag, "wrong heading"))
  for (key in names(c(spec$options, spec$preferred))) {
    optional <- key %in% names(spec$preferred)
    expected <- if (optional) spec$preferred[[key]] else spec$options[[key]]
    actual <- unlist(opts[[key]], use.names = FALSE)
    same <- identical(actual, expected) ||
      (is.numeric(expected) && is.numeric(actual) && isTRUE(all.equal(actual, expected)))
    check(same, sprintf("%s %s expected [%s], found [%s]", tag, key,
                        paste(expected, collapse = ", "), paste(actual, collapse = ", ")), optional)
  }
  check(a$status == complete && a$results$status == complete && a$version > 0 &&
          !a$has("error") && !a$results$has("error"), paste(tag, "incomplete or failed analysis"))
  fields <- yaml::read_yaml(file.path("jamovi", paste0(a$name, ".a.yaml")))$options
  for (field in fields) {
    if (!field$type %in% c("Variable", "Variables")) next
    vars <- unlist(opts[[field$name]], use.names = FALSE)
    # Older workbooks use "" for unassigned reader boxes. Check every active selection.
    if (a$name == "pathagreement" && identical(vars, "")) {
      inactive <- switch(field$name,
        readerPair1 = , readerPair2 = identical(opts$readerPairs, "all"),
        compositeReader = identical(opts$showKappaBalanced, FALSE),
        transitionBaseline = , transitionComparison = identical(opts$readerTransitions, FALSE),
        FALSE)
      if (inactive) next
    }
    check(all(vars %in% columns), paste(tag, field$name, "references missing data columns"))
  }
  elements <- a$results$group$elements
  names(elements) <- vapply(elements, function(e) e$name, character(1))
  tables <- plots <- notes <- character()
  for (el in elements) {
    if (!el$visible %in% c(0, 2)) next
    check(!el$has("error") && el$status != status$ANALYSIS_ERROR &&
            !(el$has("notice") && el$notice$type == 0), paste(tag, el$name, "result error"))
    if ((el$has("html") && nchar(el$html$content) > 100) ||
        (el$has("preformatted") && nchar(el$preformatted) > 100)) notes <- c(notes, el$name)
    if (el$has("table") && el$status == complete && length(el$table$columns) &&
        length(el$table$columns[[1]]$cells)) tables <- c(tables, el$name)
    if (!el$has("image")) next
    path <- el$image$path
    if (!check(el$status == complete && startsWith(path, paste0(folder, "/resources/")) &&
               path %in% names(files), paste(tag, el$name, "missing saved image"))) next
    pixels <- png::readPNG(files[[path]], native = TRUE)
    check(min(dim(pixels)) >= 100 && any(pixels != pixels[1]),
          paste(tag, el$name, "empty or undersized plot"))
    if (startsWith(tag, "waterfall_percentage_basic.omv") && el$name == "waterfallplot") {
      # On this 800 x 500 chart the two end bars have unobstructed PD and CR
      # labels. An earlier GUI save contained the option and state but no ink.
      if (check(all(dim(pixels) == c(500L, 800L)), paste(tag, "check the new plot layout"))) {
        rgba <- png::readPNG(files[[path]])
        ink <- apply(rgba[, , 1:3], c(1, 2), max) < 0.5
        if (dim(rgba)[3] == 4L) ink <- ink & rgba[, , 4] > 0.5
        check(sum(ink[16:33, 78:107]) >= 5L && sum(ink[442:457, 626:651]) >= 5L,
              paste(tag, "missing visible category labels at the two ends of the plot"))
      }
    }
    plots[el$name] <- path
  }
  guides <- switch(a$name,
    swimmerplot = c(showGlossary = "clinicalGlossary", showCopyReady = "copyReadyReport"),
    diagnosticmeta = c(show_methodology = "about", show_analysis_summary = "summary"),
    ihcheterogeneity = c(showGlossary = "glossary", showSummary = "summary",
                         showReportSentences = "report_sentences"),
    pathagreement = c(showWeightedKappaGuide = "weightedKappaGuide")
  )
  for (key in names(guides)) {
    if (isTRUE(opts[[key]])) check(guides[key] %in% notes, paste(tag, "missing", guides[key]))
  }
  for (key in spec$tables) check(key %in% tables, paste(tag, "missing populated table", key))
  for (key in spec$plots) check(key %in% names(plots), paste(tag, "missing plot", key))
  if (isTRUE(opts$gwetAC)) check("gwetACTable" %in% tables, paste(tag, "no Gwet table"))
  if (isTRUE(opts$pabak)) check("pabakTable" %in% tables, paste(tag, "no PABAK table"))
  # Check the table structures that replaced text cells and legacy R-code output.
  column <- function(table, field) {
    cols <- elements[[table]]$table$columns
    matches <- Filter(function(x) x$name == field, cols)
    if (length(matches) != 1L) stop(tag, " missing column ", table, "/", field)
    matches[[1L]]
  }
  values <- function(table, field, percentage = FALSE) {
    col <- column(table, field)
    if (percentage) check("pc" %in% strsplit(col$format, ",", fixed = TRUE)[[1]],
                          paste(tag, table, field, "missing percentage format"))
    vapply(col$cells, function(cell) {
      if (cell$has("d")) cell$d else if (cell$has("i")) cell$i else NA_real_
    }, numeric(1))
  }
  if (a$name == "waterfall") {
    n <- values("summaryTable", "n")
    shares <- values("summaryTable", "percent", TRUE)
    check(isTRUE(all.equal(shares, n / sum(n))), paste(tag, "response shares"))
    rates <- values("enhancedClinicalMetrics", "value", TRUE)
    expected <- if (opts$inputType == "percentage") 7 / 20 else 12 / 15
    check(isTRUE(all.equal(rates[1], expected)), paste(tag, "response rate"))
    if (opts$inputType == "percentage") {
      check(isTRUE(all.equal(rates[2], 16 / 20)), paste(tag, "disease control rate"))
      for (key in c("orr", "dcr")) {
        rate <- values("groupComparisonTable", key, TRUE)
        lower <- values("groupComparisonTable", paste0(key, "_ci_lower"), TRUE)
        upper <- values("groupComparisonTable", paste0(key, "_ci_upper"), TRUE)
        check(length(rate) == 2L && all(0 <= lower & lower <= rate & rate <= upper & upper <= 1),
              paste(tag, key, "incorrect group intervals"))
      }
    }
  }
  if (a$name == "swimmerplot") {
    check("advancedMetrics" %in% tables, paste(tag, "missing advanced metrics"))
    for (key in c("ci_lower", "ci_upper")) {
      check(column("advancedMetrics", key)$type == "number", paste(tag, key, "not numeric"))
    }
  }
  if (a$name == "ihcheterogeneity") {
    shares <- values("variancetable", "percentage", TRUE)
    variance <- values("variancetable", "variance")
    check(length(shares) == 4L && isTRUE(all.equal(shares, variance / variance[4L])),
          paste(tag, "incorrect variance shares"))
    if (isTRUE(opts$compareCompartments)) {
      cv <- values("spatialanalysistable", "cv_percent", TRUE)
      check(length(cv) == 3L && all(is.finite(cv) & cv >= 0), paste(tag, "missing spatial CV"))
    }
  }
  if (a$name == "diagnosticmeta") {
    ids <- vapply(column("individualstudies", "study")$cells, function(cell) cell$s, "")
    row <- match("Study_1", ids)
    sens <- values("individualstudies", "sensitivity", TRUE)
    specificity <- values("individualstudies", "specificity", TRUE)
    check(isTRUE(all.equal(c(sens[row], specificity[row]), c(81 / 111, 153 / 163))),
          paste(tag, "unexpected Study_1 proportions"))
  }
  if (a$name == "pathagreement") {
    check(!"readerRCode" %in% names(elements), paste(tag, "obsolete reader R-code output"))
    if (isTRUE(opts$performClustering) && isTRUE(opts$bootstrap)) {
      check("referenceComparison" %in% tables, paste(tag, "missing reference comparison"))
      estimate <- values("referenceComparison", "kappa_vs_reference")
      lower <- values("referenceComparison", "ci_lower")
      upper <- values("referenceComparison", "ci_upper")
      check(all(lengths(list(lower, estimate, upper)) == 3L) &&
              all(-1 <= lower & lower <= estimate & estimate <= upper & upper <= 1),
            paste(tag, "invalid style group confidence intervals"))
    }
    if (isTRUE(opts$sft) && length(opts$vars) == 2L) {
      check("crosstabTable" %in% tables, paste(tag, "missing reader cross-tabulation"))
      fields <- vapply(elements$crosstabTable$table$columns, function(x) x$name, "")
      keys <- grep("^n_", fields, value = TRUE)
      total <- sum(vapply(keys, function(k) sum(values("crosstabTable", k)), numeric(1)))
      check(length(keys) == 3L && total == 80, paste(tag, "two-reader cross-tabulation"))
    }
    if (opts$readerWorkflow != "off") {
      exclusions <- elements$readerReferenceExclusions
      check(is.null(exclusions) || !exclusions$visible %in% c(0, 2),
            paste(tag, "all references classified but the exclusions table is visible"))
      draws <- values("readerAccuracyTable", "attempted")
      check(length(draws) >= 9L && all(draws == 500), paste(tag, "reader bootstrap draws"))
    }
  }
  if (identical(opts$readerPopulation, "both")) {
    pop <- Filter(function(x) x$name == "population", elements$readerAccuracyTable$table$columns)
    saved <- vapply(pop[[1]]$cells, function(cell) cell$s, character(1))
    check(all(c("available", "shared") %in% saved), paste(tag, "missing reader population"))
    readers <- vapply(column("readerAccuracyTable", "reader")$cells, function(x) x$s, "")
    counts <- values("readerAccuracyTable", "n")
    score1 <- counts[readers == "score1" & saved == "available"]
    check(length(score1) == 3L && all(score1 == 174) && all(counts[saved == "shared"] == 162),
          paste(tag, "incorrect reader sample sizes"))
  }
  unname(plots)
}

check_book <- function(path, spec) {
  files <- archive(path)
  tag <- basename(path)
  for (name in c("meta", "metadata.json", "xdata.json", "data.bin", "index.html")) {
    if (!length(files[[name]])) stop("Missing or empty ", name)
  }
  data <- jsonlite::fromJSON(rawToChar(files[["metadata.json"]]))$dataSet
  check(data$rowCount == spec$rows && length(data$fields$name) == data$columnCount,
        paste(tag, "unexpected dataset dimensions"))
  numeric_fields <- switch(tag,
    swimmerplot_sample.omv = c("StartTime", "EndTime", "Surgery", "TreatmentStart",
                               "ResponseAssessment", "Progression", "EventTime"),
    diagnosticmeta_test_categorical.omv = c("true_positives", "true_negatives",
                                           "false_positives", "false_negatives", "year")
  )
  if (length(numeric_fields)) {
    types <- data$fields$measureType[match(numeric_fields, data$fields$name)]
    check(isTRUE(all(types == "Continuous")), paste(tag, "numeric fields marked categorical"))
  }
  if (tag == "ihcheterogeneity_test.omv") {
    # The text ID column changed values on repeated GUI saves with jamovi 28.19.
    # The workbook uses nominal labels to preserve the 50 original case names.
    labels <- jsonlite::fromJSON(rawToChar(files[["xdata.json"]]), simplifyVector = FALSE)
    levels <- labels$case_id$labels
    codes <- vapply(levels, function(row) row[[1L]], numeric(1))
    case_names <- vapply(levels, function(row) row[[2L]], character(1))
    stored <- readBin(files[["data.bin"]], integer(), n = spec$rows, size = 4, endian = "little")
    check(data$fields$name[1L] == "case_id" && data$fields$measureType[1L] == "Nominal" &&
            identical(case_names[match(stored, codes)], paste0("Case_", seq_len(spec$rows))),
          paste(tag, "case identifiers have changed"))
  }
  entries <- sort(grep("/analysis$", names(files), value = TRUE))
  saved <- lapply(files[entries], function(raw) RProtoBuf::read(response, raw))
  if (!length(saved) || saved[[1]]$name != "empty") stop("Missing opening lesson")
  intro <- decode(saved[[1]]$options)
  text <- paste(vapply(intro[["results//topText"]]$ops, function(op) op$insert, ""), collapse = "")
  check(length(intro[["results//heading"]]) == 1L && nzchar(intro[["results//heading"]]) &&
          grepl("synthetic", text, ignore.case = TRUE) && nchar(text) >= 300,
        paste(tag, "incomplete opening lesson"))
  for (word in spec$lesson) {
    check(grepl(tolower(word), tolower(text), fixed = TRUE), paste(tag, "lesson missing", word))
  }
  saved <- Filter(function(a) a$name != "empty", saved)
  if (length(saved) != length(spec$analyses)) stop("Unexpected number of analyses")
  plots <- character()
  for (i in seq_along(saved)) {
    a <- saved[[i]]
    if (a$ns != "OncoPath" || a$name != spec$name) stop("Unexpected analysis ", i)
    plots <- c(plots, check_analysis(a, spec$analyses[[i]], paste(tag, i), files,
                                     dirname(names(saved)[i]), data$fields$name))
  }
  images <- grep("[.]png$", names(files), value = TRUE)
  check(!anyDuplicated(plots) && setequal(plots, images), paste(tag, "unmatched cached plots"))
  cat(sprintf("%s  %d rows, %d analyses, %d plots\n", tag, data$rowCount,
              length(saved), length(plots)))
  c(analyses = length(saved), plots = length(plots))
}

books <- paste0(names(examples), ".omv")
copies <- c("waterfall_percentage_basic.omv", "waterfall_raw_longitudinal.omv",
            "swimmerplot_sample.omv")
manifest <- yaml::read_yaml("jamovi/0000.yaml")
catalog <- function(x) {
  paths <- vapply(x$datasets, function(d) d$path, character(1))
  titles <- vapply(x$datasets, function(d) d$name, character(1))
  if (anyDuplicated(paths) || anyDuplicated(titles) || !setequal(paths, books) ||
      !all(nzchar(titles))) stop("Invalid OncoPath Data Library catalog")
  setNames(titles, paths)[books]
}
titles <- catalog(manifest)
check(setequal(list.files("data", "[.]omv$"), books), "Unexpected source workbooks")
check(all(copies %in% list.files("inst/extdata", "[.]omv$")), "Missing inst/extdata examples")
totals <- c(analyses = 0, plots = 0)
source_bytes <- list()
for (i in seq_along(books)) {
  file <- books[i]
  path <- file.path("data", file)
  result <- tryCatch(check_book(path, examples[[i]]), error = function(e) {
    check(FALSE, paste(file, conditionMessage(e)))
    c(analyses = 0, plots = 0)
  })
  totals <- totals + result
  source_bytes[[file]] <- readBin(path, "raw", file.size(path))
  copy <- file.path("inst/extdata", file)
  if (file.exists(copy)) {
    check(identical(source_bytes[[file]], readBin(copy, "raw", file.size(copy))),
          paste(copy, "differs from", path))
  }
}
check(totals["analyses"] == 13, "Expected thirteen saved analyses")
check(totals["plots"] == 23, "Expected twenty-three saved plots")
if (length(args)) {
  bundle <- archive(args[1], paste0("[.]omv$|^OncoPath/jamovi(-full)?[.]yaml$|",
                                    "^OncoPath/R/(OncoPath|ggswim)/DESCRIPTION$"))
  # A reused compiler cache can ship an older commit under the same module version.
  bundled_dcf <- function(package) {
    path <- paste0("OncoPath/R/", package, "/DESCRIPTION")
    if (is.null(bundle[[path]])) stop("Missing ", path)
    con <- textConnection(rawToChar(bundle[[path]]))
    on.exit(close(con))
    read.dcf(con)
  }
  pin <- function(dcf) {
    remotes <- trimws(strsplit(dcf[1L, "Remotes"], ",", fixed = TRUE)[[1L]])
    ref <- grep("^CHOP-CGTInformatics/ggswim@[[:xdigit:]]{40}$", remotes, value = TRUE)
    if (length(ref) != 1L) stop("Expected one full ggswim commit in Remotes")
    sub("^.*@", "", ref)
  }
  expected <- pin(read.dcf("DESCRIPTION"))
  shipped <- bundled_dcf("OncoPath")
  check(shipped[1L, "Version"] == manifest$version && pin(shipped) == expected,
        "Bundled OncoPath version or dependency pin differs from source")
  dep <- bundled_dcf("ggswim")
  # URL installs record the pin in the source archive URL instead of RemoteSha.
  url_install <- "RemoteType" %in% colnames(dep) && dep[1L, "RemoteType"] == "url"
  if (url_install) {
    url <- paste0("https://github.com/CHOP-CGTInformatics/ggswim/archive/", expected, ".tar.gz")
    check("RemoteUrl" %in% colnames(dep) && trimws(dep[1L, "RemoteUrl"]) == url,
          "Bundled ggswim archive URL differs from the pinned source")
  }
  sha <- if ("RemoteSha" %in% colnames(dep)) {
    dep[1L, "RemoteSha"]
  } else if (url_install && "RemoteUrl" %in% colnames(dep)) {
    sub("[.]tar[.]gz$", "", basename(trimws(dep[1L, "RemoteUrl"])))
  } else {
    "<missing>"
  }
  check(dep[1L, "Package"] == "ggswim" && sha == expected,
        paste("ggswim commit mismatch. Expected", expected, "found", sha))
  cat("Bundled ggswim", dep[1L, "Version"], sha, "\n")
  for (path in c("OncoPath/jamovi.yaml", "OncoPath/jamovi-full.yaml")) {
    info <- yaml::yaml.load(rawToChar(bundle[[path]]))
    check(info$name == manifest$name && info$version == manifest$version &&
            identical(catalog(info), titles), paste(path, "catalog or version differs from source"))
  }
  required <- c(paste0("OncoPath/data/", books), paste0("OncoPath/R/OncoPath/extdata/", copies))
  paths <- grep("^OncoPath/(R/OncoPath/)?(extdata|data)/.*[.]omv$", names(bundle), value = TRUE)
  # Some compilers strip the R package's data directory. Check the complete
  # extra set whenever it is shipped, in addition to the Data Library copies.
  if (any(startsWith(paths, "OncoPath/R/OncoPath/data/"))) {
    required <- c(required, paste0("OncoPath/R/OncoPath/data/", books))
  }
  for (path in setdiff(required, paths)) check(FALSE, paste("Missing archive member", path))
  for (path in setdiff(paths, required)) check(FALSE, paste("Unexpected archive member", path))
  for (path in paths) {
    check(identical(bundle[[path]], source_bytes[[basename(path)]]),
          paste(path, "does not match the validated workbook"))
  }
  cat(sprintf("Read archive and checked CRCs, catalogs and %d workbook copies.\n", length(paths)))
}
if (length(failures)) stop(length(failures), " validation issues. See FAIL lines.", call. = FALSE)
cat(sprintf("PASS  %d workbooks, %d analyses, %d plots\n", length(books), totals[1], totals[2]))
