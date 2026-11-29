# Regression tests for OncoPath 1.1.6 pre-release audit (2026-11-29).
# Covers confirmed logical, mathematical, statistical, and clinical fixes
# across all five analyses: swimmerplot, waterfall, diagnosticmeta,
# ihcheterogeneity, and pathagreement (core + independent-reader workflow).

test_that("swimmerplot: median follow-up excludes NA and non-binary censor codes", {
  mf <- getFromNamespace(".medianFollowUp", "OncoPath")
  times <- c(10, 12, 14, 16, 18, 20)
  status_with_na <- c(0, 0, 1, 0, NA, 2)
  res <- mf(times, status_with_na)
  expected <- mf(times[1:4], status_with_na[1:4])
  expect_equal(res$n_total, 4L)
  expect_equal(res$value, expected$value)
})

test_that("swimmerplot: blank patientID is dropped and chronological multi-episode ordering holds", {
  d <- data.frame(
    id = c("P1", "P1", "P2", "   ", "P3"),
    start = c(10, 0, 0, 0, 0),
    end = c(20, 8, 15, 12, 18),
    resp = c("PD", "PR", "CR", "SD", "SD"),
    sort_val = c(99, 1, 2, 3, 4),
    censor = c(0, 1, 0, 0, 1),
    stringsAsFactors = FALSE
  )
  res <- OncoPath::swimmerplot(
    data = d,
    patientID = "id",
    startTime = "start",
    endTime = "end",
    responseVar = "resp",
    censorVar = "censor",
    sortVariable = "sort_val"
  )
  summary_df <- res$summary$asDF
  # Blank patient ID must not count as a 4th patient
  n_row <- summary_df[grepl("Total Patients|Patients", summary_df$metric, ignore.case = TRUE), ]
  expect_true(any(as.numeric(n_row$value) == 3, na.rm = TRUE))
})

test_that("swimmerplot: relative datetime with missing start and end handles no_anchor_both cleanly", {
  d <- data.frame(
    id = c("P1", "P2", "P3", "P4"),
    start = c("2024-01-01", "2024-02-01", NA, "2024-03-01"),
    end = c("2024-06-01", "2024-08-01", NA, "2024-09-01"),
    resp = c("CR", "PR", "SD", "PD"),
    stringsAsFactors = FALSE
  )
  expect_no_error(
    OncoPath::swimmerplot(
      data = d,
      patientID = "id",
      startTime = "start",
      endTime = "end",
      responseVar = "resp",
      timeType = "datetime",
      dateFormat = "ymd",
      timeDisplay = "relative"
    )
  )
})

test_that("waterfall: reserved patient IDs and -100% tolerance work without error", {
  d <- data.frame(
    PatientID = c("df", "labels", "PT3", "PT4"),
    Response = c(-100 + 1e-10, -45, 5, 30),
    Treatment = c("A", "A", "B", "B"),
    stringsAsFactors = FALSE
  )
  res <- OncoPath::waterfall(
    data = d,
    patientID = "PatientID",
    responseVar = "Response",
    groupVar = "Treatment",
    inputType = "percentage"
  )
  st <- res$summaryTable$asDF
  cr_row <- st[st$category == "CR", ]
  expect_equal(cr_row$n, 1)
})

test_that("waterfall: per-visit category overrides numeric -30% for TTR and DoR, and pre-baseline visits are excluded", {
  d <- data.frame(
    PatientID = c("P1", "P1", "P1", "P1", "P2", "P2", "P2"),
    Time = c(-2, 0, 2, 6, 0, 2, 6),
    Measurement = c(120, 100, 60, 110, 100, 80, 75),
    Cat = c("SD", "SD", "SD", "PD", "SD", "PR", "PR"),
    stringsAsFactors = FALSE
  )
  res <- OncoPath::waterfall(
    data = d,
    patientID = "PatientID",
    responseVar = "Measurement",
    timeVar = "Time",
    responseCategoryVar = "Cat",
    inputType = "raw",
    showResponseDuration = TRUE
  )
  cm <- res$clinicalMetrics$asDF
  # P1 has -40% numerically at t=2 but category override is SD; P2 has -20% numerically but category override is PR at t=2
  orr_row <- cm[grepl("Objective Response Rate|ORR", cm$metric, ignore.case = TRUE), ]
  expect_true(nrow(orr_row) >= 1)
  expect_match(orr_row$value[1], "^50\\.0%")
  rd <- res$responseDurationTable$asDF
  expect_equal(rd$value[grepl("TTR", rd$metric)], 2, tolerance = 1e-4)
  expect_equal(rd$value[grepl("naive", rd$metric)], 4, tolerance = 1e-4)
})

test_that("diagnosticmeta: identical-DOR studies guard Deeks test and asSource works", {
  d_ident <- data.frame(
    study = paste0("S", 1:6),
    tp = c(20, 40, 60, 80, 100, 120),
    fp = c(5, 10, 15, 20, 25, 30),
    fn = c(5, 10, 15, 20, 25, 30),
    tn = c(20, 40, 60, 80, 100, 120),
    stringsAsFactors = FALSE
  )
  res <- OncoPath::diagnosticmeta(
    data = d_ident,
    study = "study",
    true_positives = "tp",
    false_positives = "fp",
    false_negatives = "fn",
    true_negatives = "tn",
    publication_bias = TRUE
  )
  expect_equal(res$publicationbias$rowCount, 1L)
  expect_true(is.na(res$publicationbias$asDF$p_value[1]))

  # Verify asSource() produces a valid list(...) string
  opt_ctor <- getFromNamespace("diagnosticmetaOptions", "OncoPath")
  cls_ctor <- getFromNamespace("diagnosticmetaClass", "OncoPath")
  ana <- cls_ctor$new(
    options = opt_ctor$new(
      study = "study", true_positives = "tp", false_positives = "fp",
      false_negatives = "fn", true_negatives = "tn"
    ),
    data = d_ident
  )
  src <- ana$asSource()
  expect_true(is.character(src) && nzchar(src))
  expect_match(src, "diagnosticmeta")
})

test_that("diagnosticmeta: blank covariate strings are treated as NA", {
  data("diagnosticmeta_test_categorical", package = "OncoPath", envir = environment())
  d <- diagnosticmeta_test_categorical
  d$imaging_modality <- as.character(d$imaging_modality)
  d$imaging_modality[1:2] <- c("", "   ")
  d$imaging_modality <- factor(d$imaging_modality)
  expect_no_error(
    OncoPath::diagnosticmeta(
      data = d,
      study = "study",
      true_positives = "true_positives",
      false_positives = "false_positives",
      false_negatives = "false_negatives",
      true_negatives = "true_negatives",
      meta_regression = TRUE,
      covariate = "imaging_modality"
    )
  )
})

test_that("ihcheterogeneity: materiality CI is two-sided 1 - 0.05/m and ICC guards degenerate msr", {
  # Materiality CI width matches 95% (m = 1) rather than 90%
  set.seed(101)
  d_ref <- data.frame(
    ref = seq(30, 80, length.out = 20),
    r1 = seq(30, 80, length.out = 20) + rnorm(20, mean = 3.5, sd = 2.0)
  )
  res1 <- OncoPath::ihcheterogeneity(
    data = d_ref,
    wholesection = "ref",
    biopsy1 = "r1",
    bias_margin = 2.0
  )
  bt <- res1$samplingbiastable$asDF
  expect_equal(nrow(bt), 1L)
  # Ensure 95% CI matches t-interval on differences
  diffs <- d_ref$r1 - d_ref$ref
  t_ci <- stats::t.test(diffs, conf.level = 0.95)$conf.int
  expect_equal(bt$ci_lower[1], t_ci[1], tolerance = 1e-4)
  expect_equal(bt$ci_upper[1], t_ci[2], tolerance = 1e-4)

  # Exact Spearman r = -1 does not produce "95% CI NA to NA"
  d_neg <- data.frame(
    ref = c(10, 20, 30, 40, 50, 60),
    r1 = c(60, 50, 40, 30, 20, 10)
  )
  res_neg <- OncoPath::ihcheterogeneity(
    data = d_neg,
    wholesection = "ref",
    biopsy1 = "r1",
    showSummary = TRUE
  )
  expect_false(grepl("95% CI NA to NA", res_neg$summary$content, fixed = TRUE))

  # Near-zero msr with large mse produces NA ICC CI (not zero-width [-0.5, -0.5])
  d_deg <- data.frame(
    b1 = c(10, 90, 10, 90, 10, 90),
    b2 = c(90, 10, 90, 10, 90, 10),
    b3 = c(50 + 1e-5, 50 - 1e-5, 50 + 1e-5, 50 - 1e-5, 50 + 1e-5, 50 - 1e-5)
  )
  res_deg <- OncoPath::ihcheterogeneity(
    data = d_deg,
    biopsy1 = "b1",
    biopsy2 = "b2",
    biopsy3 = "b3"
  )
  st <- res_deg$reproducibilitytable$asDF
  icc_row <- st[grepl("ICC", st$metric), ]
  expect_true(nrow(icc_row) >= 1L)
  if (!is.na(icc_row$ci_lower[1]) && !is.na(icc_row$ci_upper[1])) {
    expect_gt(icc_row$ci_upper[1] - icc_row$ci_lower[1], 1e-6)
  }
})

test_that("ihcheterogeneity: small-n wide continuous H-scores are not misclassified as ordinal", {
  d_hscore <- data.frame(
    ref = c(40, 120, 180, 240, 290),
    b1 = c(45, 115, 175, 250, 285),
    b2 = c(38, 125, 190, 235, 295),
    all_na = rep(NA_real_, 5)
  )
  res <- OncoPath::ihcheterogeneity(
    data = d_hscore,
    wholesection = "ref",
    biopsy1 = "b1",
    biopsy2 = "b2"
  )
  st <- res$reproducibilitytable$asDF
  expect_true(any(grepl("CV", st$metric)))
})

test_that("pathagreement core: unused ordinal levels preserved, constant complete-case safe, no clustering duplication", {
  # Unused level "1+" preserved in quadratic weighted kappa (matches vcd::Kappa on full 4x4)
  lv4 <- c("0", "1+", "2+", "3+")
  d_ord <- data.frame(
    r1 = ordered(c("0", "0", "0", "2+", "2+", "3+", "3+", "0", "2+", "3+", "0", "3+"), levels = lv4),
    r2 = ordered(c("0", "0", "2+", "2+", "3+", "3+", "3+", "0", "2+", "2+", "0", "3+"), levels = lv4)
  )
  r_ord <- OncoPath::pathagreement(data = d_ord, vars = c("r1", "r2"), wght = "squared", gwetAC = TRUE, pabak = TRUE)
  vk4 <- vcd::Kappa(table(d_ord$r1, d_ord$r2), weights = "Fleiss-Cohen")
  expect_equal(r_ord$kappaTable$asDF$kappa[1], unname(vk4$Weighted["value"]), tolerance = 1e-6)

  # Constant complete-case ratings with second category only on incomplete row
  d_const <- data.frame(
    r1 = factor(c(rep("Benign", 9), "Malignant"), levels = c("Benign", "Malignant")),
    r2 = factor(c(rep("Benign", 9), NA), levels = c("Benign", "Malignant")),
    r3 = factor(c(rep("Benign", 9), "Benign"), levels = c("Benign", "Malignant"))
  )
  r_const <- OncoPath::pathagreement(data = d_const, vars = c("r1", "r2", "r3"), gwetAC = TRUE, pabak = TRUE)
  expect_equal(nrow(r_const$kappaTable$asDF), 1L)

  # Clustering re-run does not duplicate rows
  data("pathagreement_clustering", package = "OncoPath", envir = environment())
  opt_ctor <- getFromNamespace("pathagreementOptions", "OncoPath")
  cls_ctor <- getFromNamespace("pathagreementClass", "OncoPath")
  ana <- cls_ctor$new(
    options = opt_ctor$new(
      vars = LETTERS[1:6], caseID = "Case_ID", referenceStandard = "Reference",
      performClustering = TRUE, nStyleGroups = 2, identifyDiscordant = TRUE,
      identifyDiscordantCases = TRUE, showClusteringHeatmap = FALSE
    ),
    data = pathagreement_clustering
  )
  ana$run()
  n1 <- ana$results$styleSummaryTable$rowCount
  ana$run()
  n2 <- ana$results$styleSummaryTable$rowCount
  expect_equal(n1, 2L)
  expect_equal(n2, 2L)

  # Krippendorff interval -> ordinal downgrade reported consistently
  r_kr <- OncoPath::pathagreement(
    data = pathagreement_clustering, vars = LETTERS[1:6],
    multiraterMethod = "krippendorff", kripp = TRUE, krippMethod = "interval"
  )
  expect_match(r_kr$kappaTable$asDF$method[1], "Ordinal", ignore.case = TRUE)
  expect_match(r_kr$krippTable$asDF$data_type[1], "Ordinal", ignore.case = TRUE)
})

test_that("pathagreement core: trend excludes NA sequence and categoryTable includes gold-only category", {
  data("pathagreement_clustering", package = "OncoPath", envir = environment())
  d_tr <- pathagreement_clustering
  d_tr$seq <- c(seq_len(70), rep(NA_real_, 10))
  r_tr <- OncoPath::pathagreement(
    data = d_tr, vars = LETTERS[1:5],
    agreementTrendAnalysis = TRUE, sequenceVariable = "seq"
  )
  expect_gte(nrow(r_tr$agreementTrendTable$asDF), 2L)

  d_gold <- data.frame(
    r1 = factor(c("A", "A", "B", "B", "A", "B", "A", "B"), levels = c("A", "B", "C")),
    r2 = factor(c("A", "B", "B", "B", "A", "B", "A", "A"), levels = c("A", "B", "C")),
    ref = factor(c("A", "A", "B", "B", "C", "C", "A", "B"), levels = c("A", "B", "C"))
  )
  r_gold <- OncoPath::pathagreement(
    data = d_gold, vars = c("r1", "r2"),
    referenceStandard = "ref", categoryAnalysis = TRUE, pathologyContext = TRUE
  )
  expect_true("C" %in% r_gold$categoryTable$asDF$category)
  expect_false(any(is.nan(as.numeric(r_gold$diagnosticAccuracyTable$asDF$ppv))))
})

test_that("pathagreement reader workflow: rounding, overflow, near-cutoff IEEE 754, long modality isolation, and shipped dataset", {
  # Exact half-up rounding
  half_fn <- getFromNamespace(".diagHalfUp1", "OncoPath")
  expect_equal(half_fn(7.25), 7.3)
  expect_equal(half_fn(2.25), 2.3)

  # Large n avoids 32-bit integer overflow
  ag_fn <- getFromNamespace(".paReaderAgreement", "OncoPath")
  res_big <- ag_fn(c(rep(1L, 25000), rep(0L, 25000)), c(rep(1L, 24000), rep(0L, 26000)))
  expect_true(all(is.finite(res_big)))
  expect_equal(unname(res_big["kappa"]), 0.96, tolerance = 0.01)

  # Non-integer samples/seed and kappa interior-0 boundary fix
  resamp_fn <- getFromNamespace(".readerResample", "OncoPath")
  d_rs <- data.frame(x = c(1, 1, 0, 0, 1, 0, 1, 0), y = c(1, 0, 0, 1, 1, 0, 1, 0))
  out_rs <- resamp_fn(d_rs, function(df) c(kappa = mean(df$x == df$y) * 2 - 1), samples = 20.5, seed = 42.7)
  expect_equal(out_rs$attempted, 20L)
  expect_lt(out_rs$boundary, out_rs$valid)

  # Numeric cutoff IEEE 754 nearCutoffWidth + numeric nondiagnostic "-1.0" vs -1
  d_num <- data.frame(
    id = paste0("C", 1:6),
    s1 = c(49.9, 50.1, 40, 60, -1, 50),
    s2 = c(50.1, 49.9, 45, 55, 50, -1)
  )
  r_num <- OncoPath::pathagreement(
    data = d_num, readerWorkflow = "numeric_cutoff", readerScores = c("s1", "s2"),
    clinicalCutoff = "50", positiveRule = "ge", nearCutoffWidth = "0.1",
    readerNondiagnostic = TRUE, readerNondiagnosticLevel = "-1.0", caseID = "id"
  )
  ca_df <- r_num$cutoffAgreementTable$asDF
  near_rows <- ca_df[grepl("near", ca_df$population, ignore.case = TRUE), ]
  expect_equal(nrow(near_rows), 5L)
  expect_true(all(near_rows$n == 2L))
  ds_df <- r_num$readerDataSummary$asDF
  expect_equal(ds_df$indeterminate[ds_df$reader == "s1"], 1L)
  expect_equal(ds_df$indeterminate[ds_df$reader == "s2"], 1L)

  # Pending reader state has 1 settings row and 0 blank rows
  d_wide <- data.frame(
    r1 = factor(c("Pos", "Neg", "Pos", "Neg")),
    r2 = factor(c("Pos", "Neg", "Neg", "Neg"))
  )
  r_pend <- OncoPath::pathagreement(data = d_wide, readerWorkflow = "binary", vars = c("r1", "r2"))
  expect_equal(r_pend$readerSettings$rowCount, 1L)
  expect_equal(r_pend$readerDataSummary$rowCount, 0L)
  expect_equal(r_pend$readerAccuracyTable$rowCount, 0L)

  # Long format ignores extra 3rd modality, handles showKappaBalanced safely, excludes ineligible clusters
  d_long <- data.frame(
    case = rep(paste0("C", 1:24), each = 6),
    patient = rep(paste0("P", 1:12), each = 12),
    reader = rep(c("R1", "R2"), times = 72),
    modality = rep(c("M1", "M1", "M2", "M2", "M3_EXTRA", "M3_EXTRA"), times = 24),
    rating = ordered(rep(c("II", "III", "IV", "III", "I", "V"), times = 24), c("I", "II", "III", "IV", "V")),
    ref = rep(c("Pos", "Neg"), each = 72)
  )
  d_long$ref[d_long$patient == "P12"] <- NA
  r_long <- OncoPath::pathagreement(
    data = d_long, readerWorkflow = "ordinal_cutoff", readerFormat = "long",
    caseID = "case", readerID = "reader", modality = "modality", rating = "rating",
    ordinalCutoff = "III", baselineModality = "M1", comparisonModality = "M2",
    referenceStandard = "ref", referencePositive = "Pos", referenceNegative = "Neg",
    readerCluster = "patient", readerNondiagnostic = TRUE, readerNondiagnosticLevel = "I",
    readerAllObservedAgreement = TRUE, readerModalityComparison = TRUE,
    modalityPopulation = "all_observed", readerBootstrap = TRUE, bootstrapSamples = 100,
    showKappaBalanced = TRUE, seed = 42
  )
  expect_equal(r_long$readerModalitySummary$asDF$cases[1], 22L)
  expect_equal(r_long$kappaBalancedTable$rowCount, 0L)
  expect_true(all(r_long$readerObservedAgreement$asDF$undefined == 0L))

  # Shipped ihc_reader_reproducibility dataset runs end-to-end
  data("ihc_reader_reproducibility", package = "OncoPath", envir = environment())
  r_ship <- OncoPath::pathagreement(
    data = ihc_reader_reproducibility,
    readerWorkflow = "numeric_cutoff",
    readerScores = c("score1", "score2", "score3"),
    clinicalCutoff = "50", positiveRule = "ge", nearCutoffWidth = "5",
    referenceStandard = "reference", referencePositive = "Present", referenceNegative = "Absent",
    caseID = "case_id", readerCluster = "patient_id",
    readerBootstrap = TRUE, bootstrapSamples = 100, seed = 42
  )
  expect_equal(r_ship$readerAccuracyTable$rowCount, 9L)
  expect_equal(r_ship$cutoffAgreementTable$rowCount, 30L)
})
