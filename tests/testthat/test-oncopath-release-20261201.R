test_that("swimmer follow-up status belongs to the latest episode end", {
  d <- data.frame(id = c("A", "A", "B", "C", "D", "D"),
                  start = c(0, 4, 0, 0, 0, 2), end = c(3, 8, 7, 11, 6, 6),
                  status = c(0, NA, 0, 0, 0, 1))
  result <- OncoPath::swimmerplot(d, patientID = "id", startTime = "start",
    endTime = "end", censorVar = "status", censorCoding = "one_event_01",
    timeUnit = "months")
  # Reverse KM: D's tied endpoint is an event (reversed censoring at 6).
  # B and C are the two known censored patients, at 7 and 11.
  expect_equal(result$advancedMetrics$asDF$metric_value[1], 9)
  expect_match(.native_notice_text(result), "1 of 4 patients have no censoring/event value", fixed = TRUE)
  expect_setequal(as.character(result$plot$state$arrow_data$patient_id), c("B", "C"))
})

test_that("interrater analysis rejects comparisons of a reader against itself", {
  d <- data.frame(a = factor(rep(c("No", "Yes"), 4)),
                  b = factor(rep(c("Yes", "Yes", "No", "No"), 2)))
  expect_error(OncoPath::pathagreement(d, vars = c("a", "b"), referenceStandard = "a"),
               "reference must be a separate column")
  expect_error(OncoPath::pathagreement(d, vars = c("a", "b"), readerWorkflow = "binary",
    readerPositive = "Yes", readerNegative = "No", referenceStandard = "a",
    referencePositive = "Yes", referenceNegative = "No"), "reference must be a separate column")
  long <- data.frame(case = rep(1:4, each = 4), reader = rep(c("A", "B"), 8),
    modality = rep(c("Baseline", "Baseline", "Comparison", "Comparison"), 4),
    rating = factor(rep(c("Yes", "No"), each = 8)))
  expect_error(OncoPath::pathagreement(long, readerWorkflow = "binary", readerFormat = "long",
    caseID = "case", readerID = "reader", modality = "modality", rating = "rating",
    baselineModality = "Baseline", comparisonModality = "Comparison",
    readerPositive = "Yes", readerNegative = "No", referenceStandard = "rating",
    referencePositive = "Yes", referenceNegative = "No"), "reference must be a separate column")
})

test_that("reader cutoff tables populate after jamovi initializes without cases", {
  d <- data.frame(id = LETTERS[1:6], a = c(48, 51, 10, 90, 52, NA),
                  b = c(51, 49, 10, 90, 54, 60))
  opts <- getFromNamespace("pathagreementOptions", "OncoPath")$new(
    readerWorkflow = "numeric_cutoff", readerScores = c("a", "b"), clinicalCutoff = "50",
    nearCutoffWidth = "5", caseID = "id")
  a <- getFromNamespace("pathagreementClass", "OncoPath")$new(options = opts, data = d[0, ])
  a$init()
  private <- a$.__enclos_env__$private
  private$.data <- d
  expect_no_error(a$run())
  expect_equal(a$results$cutoffDisagreementCases$rowCount, 2L)
  private$.data <- transform(d, b = a)
  expect_no_error(a$run())
  expect_equal(a$results$cutoffDisagreementCases$rowCount, 0L)
})
