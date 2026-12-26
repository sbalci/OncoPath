# Regression tests for the OncoPath 1.1.7 re-audit (2026-11-30). Each test fails on 1.1.6.

html_text <- function(x) gsub("\\s+", " ", gsub("<[^>]+>", " ", x))

test_that("swimmerplot: exclusion notice names no phantom '()' response or status", {
  d <- data.frame(id = c("A", "B", "C", "D"), s = 0, e = c(5, 8, NA, 12),
                  r = c("PR", "SD", NA, "CR"), c = c(0, 1, NA, 1))
  res <- OncoPath::swimmerplot(data = d, patientID = "id", startTime = "s", endTime = "e",
                               responseVar = "r", censorVar = "c")
  txt <- html_text(res$notices$content)
  expect_match(txt, "Rows excluded", fixed = TRUE)
  expect_false(grepl("not used: ()", txt, fixed = TRUE))
  expect_false(grepl("recorded response that is not used", txt, fixed = TRUE))
})

test_that("swimmerplot: an event on an excluded row is named in the exclusion notice", {
  d <- data.frame(id = c("A", "A", "B"), s = c(0, 10, 0), e = c(10, NA, 6),
                  ev = c("Scan", "Death", "Scan"), evt = c(4, 12, 3))
  res <- OncoPath::swimmerplot(data = d, patientID = "id", startTime = "s", endTime = "e",
                               showEventMarkers = TRUE, eventVar = "ev", eventTimeVar = "evt")
  expect_match(html_text(res$notices$content), "event marker that is not drawn or counted: A (Death)", fixed = TRUE)
})

test_that("waterfall: an NE visit without a measurement does not extend duration of response", {
  d <- data.frame(id = rep(c("a", "b"), each = 4), t = rep(c(0, 6, 12, 18), 2),
                  m = c(100, 60, 55, NA, 100, 50, 45, 40),
                  cat = c(NA, "PR", "PR", "NE", NA, "PR", "PR", "PR"))
  run <- function(x) OncoPath::waterfall(data = x, patientID = "id", responseVar = "m", timeVar = "t",
                                         inputType = "raw", responseCategoryVar = "cat",
                                         showResponseDuration = TRUE)
  with_ne <- run(d)
  without_ne <- run(transform(d, cat = ifelse(cat == "NE", NA, cat)))
  # oracle: a censored at 12 (DoR 6), b censored at 18 (DoR 12); person-time 12 + 18
  expect_equal(with_ne$responseDurationTable$asDF, without_ne$responseDurationTable$asDF)
  expect_equal(with_ne$personTimeTable$asDF, without_ne$personTimeTable$asDF)
})

test_that("diagnosticmeta: cleared predictive-value table keeps its prevalence column", {
  d <- data.frame(s = paste0("S", 1:4), tp = c(20, 30, 25, 40), fp = c(5, 3, 6, 4),
                  fn = c(4, 6, 5, 8), tn = c(50, 60, 55, 70))
  res <- OncoPath::diagnosticmeta(data = d, study = "s", show_interpretation = TRUE)
  expect_equal(res$predictiveValues$asDF$prevalence, c(0.05, 0.10, 0.20, 0.50))
})

test_that("diagnosticmeta: predictive values set by the continuity correction are flagged", {
  set.seed(1)
  k <- 12
  d <- data.frame(s = paste0("S", seq_len(k)), tp = sample(20:40, k, TRUE),
                  fp = sample(2:8, k, TRUE), fn = c(rep(0, 10), 1, 2), tn = sample(40:80, k, TRUE))
  res <- OncoPath::diagnosticmeta(data = d, study = "s", true_positives = "tp",
                                  false_positives = "fp", false_negatives = "fn",
                                  true_negatives = "tn", show_interpretation = TRUE)
  notes <- vapply(res$predictiveValues$notes, function(n) n$note, "")
  expect_true(any(grepl("NPV values here are set largely by the continuity correction", notes, fixed = TRUE)))
})

test_that("pathagreement: trend significance prints the p-value, not a placeholder", {
  data("pathagreement_clustering", package = "OncoPath")
  res <- OncoPath::pathagreement(data = pathagreement_clustering, vars = LETTERS[1:12],
                                 agreementTrendAnalysis = TRUE)
  txt <- paste(unlist(res$agreementTrendTable$asDF), collapse = " ")
  expect_false(grepl("{", txt, fixed = TRUE))
  expect_match(txt, "p ", fixed = TRUE)
})

test_that("pathagreement: style-group discordant cases do not depend on label spelling", {
  data("pathagreement_clustering", package = "OncoPath")
  run <- function(x) OncoPath::pathagreement(data = x, vars = LETTERS[1:12], caseID = "Case_ID",
                                             performClustering = TRUE, identifyDiscordantCases = TRUE)
  relabel <- pathagreement_clustering
  for (v in LETTERS[1:12])
    relabel[[v]] <- factor(sub("Adenocarcinoma", "Zadeno", as.character(relabel[[v]])))
  a <- run(pathagreement_clustering)$discordantCasesTable$asDF
  b <- run(relabel)$discordantCasesTable$asDF
  expect_setequal(as.character(a$case_id), as.character(b$case_id))
})

test_that("pathagreement: ordinal Krippendorff's alpha is not computed on alphabetical text order", {
  lv <- c("Benign", "Atypical", "Malignant")
  set.seed(9)
  t0 <- sample(1:3, 50, TRUE)
  mk <- function() lv[pmin(3, pmax(1, t0 + sample(c(-1, 0, 0, 1), 50, TRUE)))]
  d <- data.frame(a = factor(mk()), b = factor(mk()), c = factor(mk()))
  res <- OncoPath::pathagreement(data = d, vars = c("a", "b", "c"), kripp = TRUE, krippMethod = "ordinal")
  m <- t(sapply(d, function(x) match(as.character(x), sort(lv))))
  # Compare pairs within a case to two distinct ratings drawn from the full panel.
  observed <- mean(apply(m, 2, function(case) mean(utils::combn(case, 2, diff) != 0)))
  expected <- mean(utils::combn(as.vector(m), 2, diff) != 0)
  expect_equal(res$krippTable$asDF$alpha, 1 - observed / expected, tolerance = 1e-8)
  expect_match(html_text(res$warnings$content), "nominal alpha is reported", fixed = TRUE)
})

test_that("pathagreement: Gwet and PABAK bands agree with kappa at the cut-points", {
  cls <- getFromNamespace("pathagreementClass", "OncoPath")
  opts <- getFromNamespace("pathagreementOptions", "OncoPath")$new()
  obj <- cls$new(options = opts, data = data.frame())
  p <- obj$.__enclos_env__$private
  expect_match(p$.interpretGwetAC(0.20), "Slight", fixed = TRUE)
  expect_match(p$.interpretGwetAC(0.80), "Substantial", fixed = TRUE)
  expect_match(p$.interpretPABAK(0.40, 0.4), "Fair", fixed = TRUE)
})

test_that("pathagreement: one rater selected shows guidance, not an error", {
  d <- data.frame(a = factor(c("x", "y", "x")), b = factor(c("x", "y", "y")))
  expect_no_error(OncoPath::pathagreement(data = d, vars = "a"))
})

test_that("ihcheterogeneity: an exact linear region gives no zero-width proportional-bias CI", {
  levelFit <- function(d, L) {
    cls <- getFromNamespace("ihcheterogeneityClass", "OncoPath")
    opts <- getFromNamespace("ihcheterogeneityOptions", "OncoPath")$new()
    cls$new(options = opts, data = data.frame())$.__enclos_env__$private$.levelFit(d, L)
  }
  set.seed(3)
  ws <- runif(30, 5, 95)
  # Exact linear relation is flagged as exact_linear with NA SE (no zero-width CI)
  # so deterministic slope bias cannot silently pass as "ruled out".
  fit_exact <- levelFit((0.9 * ws + 3) - ws, ws)
  expect_true(isTRUE(fit_exact$exact_linear))
  expect_true(is.na(fit_exact$se))
  expect_equal(fit_exact$slope, -0.1, tolerance = 1e-10)
  expect_false(is.null(levelFit(rnorm(30) + 0.1 * ws, ws)))
})

test_that("pathagreement: data-dependent rows exist when .init() sees no data rows (as in jamovi)", {
  # jamovi calls .init() with the columns but zero rows, then .run() with the data.
  # Rows keyed on cases or style groups were built only in .init(), so in jamovi
  # clustering failed with "rowKey 'A' not found" and the trend table with
  # "rowKey 'Cases 1-16' not found". testthat's pathagreement() never saw it.
  data("pathagreement_clustering", package = "OncoPath")
  d <- pathagreement_clustering
  opts <- getFromNamespace("pathagreementOptions", "OncoPath")$new(
    vars = LETTERS[1:12], caseID = "Case_ID", performClustering = TRUE,
    identifyDiscordantCases = TRUE, agreementTrendAnalysis = TRUE,
    consensus = TRUE, show_consensus_table = TRUE, caseDifficultyScoring = TRUE)
  a <- getFromNamespace("pathagreementClass", "OncoPath")$new(options = opts, data = d[0, ])
  a$init()
  a$.__enclos_env__$private$.data <- d
  expect_no_error(a$run())
  expect_equal(a$results$diagnosticStyleTable$rowCount, 12)
  expect_gt(a$results$agreementTrendTable$rowCount, 0)
  expect_equal(a$results$consensusTable$rowCount, nrow(d))
  expect_false(grepl("not found", html_text(a$results$warnings$content), fixed = TRUE))
})
