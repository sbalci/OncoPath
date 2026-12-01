test_that("diagnostic marginal tests and fixed-effect uncertainty are described accurately", {
  d <- data.frame(study = paste0("S", 1:8), tp = 60:67, fn = 20:27, fp = 10:17, tn = 80:87)
  x <- OncoPath::diagnosticmeta(d, study = "study", true_positives = "tp",
    false_negatives = "fn", false_positives = "fp", true_negatives = "tn", method = "fixed")
  notes <- paste(vapply(x$bivariateresults$notes, function(n) n$note, ""), collapse = "\n")
  expect_match(notes, "equals 50% for that margin", fixed = TRUE)
  expect_false(grepl("no better than chance", notes, fixed = TRUE))
  expect_false(grepl("narrower than", notes, fixed = TRUE))
  expect_match(notes, "non-significant heterogeneity test does not establish", fixed = TRUE)
  expect_false(grepl("narrower than", x$notices$content, fixed = TRUE))
  expect_match(x$notices$content, "not merely because a heterogeneity test is non-significant", fixed = TRUE)
})

release_dta_counts <- function() {
  data.frame(
    study = paste0("S", seq_len(6)),
    tp = c(8, 14, 11, 15, 19, 9), fn = c(92, 84, 88, 91, 110, 100),
    tn = c(39, 45, 55, 60, 55, 43), fp = c(71, 96, 59, 80, 85, 42)
  )
}

release_dta_fit <- function(d, ...) {
  OncoPath::diagnosticmeta(d, study = "study", true_positives = "tp", true_negatives = "tn",
    false_positives = "fp", false_negatives = "fn", ...)
}

test_that("diagnostic summary uses the likelihood-ratio direction and correct denominators", {
  out <- release_dta_fit(release_dta_counts(), method = "fixed", show_analysis_summary = TRUE)
  fit <- out$bivariateresults$asDF
  expect_lt(fit['"plr"', "estimate"], 1)
  expect_gt(fit['"nlr"', "estimate"], 1)
  summary <- out$summary$content
  expect_match(summary, "lowers the post-test odds of disease after a positive result", fixed = TRUE)
  expect_match(summary, "raises the post-test odds of disease after a negative result", fixed = TRUE)
  expect_no_match(summary, "provides <em>minimal</em> evidence FOR disease", fixed = TRUE)
  expect_no_match(summary, "provides <em>minimal</em> evidence AGAINST disease", fixed = TRUE)
  expect_no_match(summary, "share of positive results are expected to be false positives", fixed = TRUE)

  d <- release_dta_counts()
  d$tp <- d$fp <- 50L
  d$fn <- d$tn <- 50L
  neutral <- release_dta_fit(d, method = "fixed", show_analysis_summary = TRUE)$summary$content
  expect_match(neutral, "leaves the post-test odds of disease unchanged after a positive result", fixed = TRUE)
  expect_match(neutral, "leaves the post-test odds of disease unchanged after a negative result", fixed = TRUE)
})

test_that("the same count column cannot stand for two diagnostic cells", {
  expect_error(OncoPath::diagnosticmeta(release_dta_counts(), study = "study",
    true_positives = "tp", false_positives = "tp", true_negatives = "tn", false_negatives = "fn"),
    "Choose a different column for each of TP, FP, FN and TN", fixed = TRUE)
})

test_that("a below-diagonal SROC fit reports direction without declaring poor fit", {
  out <- release_dta_fit(release_dta_counts(), bivariate_analysis = FALSE,
    hsroc_analysis = TRUE, show_interpretation = TRUE)
  phm <- out$hsrocresults$asDF
  expect_gt(phm['"theta"', "estimate"], 1)
  expect_lt(phm['"auc"', "estimate"], 0.5)
  expect_match(out$notices$content, "curve is below the chance diagonal", fixed = TRUE)
  expect_no_match(out$notices$content, "model does not fit", fixed = TRUE)
  expect_match(out$interpretation$content, "Different sensitivity and specificity pairs", fixed = TRUE)
  expect_no_match(out$interpretation$content, "Excellent overall discriminative ability", fixed = TRUE)
})

test_that("Deeks output is descriptive with fewer than ten studies", {
  d <- release_dta_counts()
  res <- release_dta_fit(d, bivariate_analysis = FALSE, publication_bias = TRUE)
  table <- res$publicationbias$asDF
  diseased <- d$tp + d$fn
  nondiseased <- d$tn + d$fp
  ess <- 4 / (1 / diseased + 1 / nondiseased)
  weighted <- stats::lm(log(d$tp) + log(d$tn) - log(d$fp) - log(d$fn) ~ I(1 / sqrt(ess)),
    weights = ess)
  slope <- summary(weighted)$coefficients[2, ]
  expect_equal(table$statistic, unname(slope[3]), tolerance = 1e-10)
  expect_equal(table$p_value, unname(slope[4]), tolerance = 1e-10)
  expect_match(table$interpretation, "Descriptive only: fewer than 10 studies", fixed = TRUE)
})

test_that("nonconvergent univariate models leave I-squared and tau-squared blank", {
  testthat::local_mocked_bindings(rma = function(...) stop("mocked estimation failure"),
    .package = "metafor")
  d <- release_dta_counts()
  res <- release_dta_fit(d, bivariate_analysis = FALSE, heterogeneity_analysis = TRUE)
  table <- res$heterogeneity$asDF
  logits <- cbind(log(d$tp / d$fn), log(d$tn / d$fp))
  weights <- cbind(1 / (1 / d$tp + 1 / d$fn), 1 / (1 / d$tn + 1 / d$fp))
  q <- vapply(seq_len(ncol(logits)), function(j) {
    values <- logits[, j]
    w <- weights[, j]
    sum(w * (values - stats::weighted.mean(values, w))^2)
  }, numeric(1))
  expect_equal(table$q_statistic, q, tolerance = 1e-10)
  expect_equal(table$p_value, stats::pchisq(q, df = nrow(d) - 1, lower.tail = FALSE), tolerance = 1e-10)
  expect_true(all(is.na(table$i_squared)))
  expect_true(all(is.na(table$tau_squared)))
})
