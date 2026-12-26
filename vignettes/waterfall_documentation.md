# Treatment Response Analysis Documentation

Open **Data Library → OncoPath** and select the workbook that matches the available measurements.

Use dated post-baseline response labels for per-visit overrides. In that mode
an untimed category does not replace a measured response. A single static
best-response category supplies no onset date.

| Workbook | Variable roles and settings | Check in the results |
| --- | --- | --- |
| Waterfall Plot | `PatientID`, `Response` and `Treatment`, percentage changes, no time variable, category labels | 7/20 objective responses (35%) and 16/20 with disease control (80%). Sort by patient ID to inspect PT07 at −30% and PT17 at +20%. |
| Waterfall and Spider Plot | `PatientID`, `Measurement` and `Time`, raw mm, months, median line, spider and duration options | 12/15 objective responses (80%). PT15 has a best change of −40% at month 2 and progresses at month 6. Median time to first response is two months. |

The standalone R dataset `waterfall_raw_longitudinal` and corresponding CSV use a different
synthetic measurement series. Their 11/15 responses (73.3%) and median time to first
response of four months are specific to those values.

## Feature Summary

The Treatment Response analysis creates waterfall plots from one tumor burden change per patient
and spider plots from repeated measurements. It uses thresholds adapted from RECIST v1.1 and can
accept a supplied response category. If a protocol requires a lesion-level assessment, complete that assessment upstream.

The module's features can be broadly categorized as follows:

*   **Plotting:** Generates waterfall plots (best response per patient) and spider plots (response trajectories over time).
*   **Data Handling:** Processes raw tumor measurements to calculate percentage changes or uses pre-calculated percentages. Handles missing data and validates input.
*   **Response categories:** Assigns CR, PR, SD and PD from percent-change thresholds adapted from RECIST v1.1. This is not a RECIST v1.1 assessment: one burden value per patient and visit, no target-lesion summation, no new-lesion or non-target assessment, no confirmation.
*   **Group Analysis:** Advanced group-based coloring system for comparing treatment arms, disease subtypes, or other patient groupings.
*   **Clinical Metrics:** Calculates Objective Response Rate (ORR), Disease Control Rate (DCR), and person-time metrics.
*   **Customization:** Options for sorting, thresholds, labeling, color schemes, and plot aesthetics with dual coloring strategies.
*   **Data Export:** Allows adding the calculated response category back to the data.

## Feature Details

The following table provides a detailed mapping of the module's features, from the user interface to the underlying R functions.

| Feature | YAML argument (`.a.yaml`) | UI label | Results section (`.r.yaml`) | R function (`.b.R`) |
| --- | --- | --- | --- | --- |
| **Data** | | | | |
| Patient ID | `patientID` | Patient ID | all | `.validateData`, `.processData` |
| Response value | `responseVar` | Response Measurement | all | `.validateData`, `.processData` |
| Time variable | `timeVar` | Time Variable (if used) | `spiderplot`, `responseDurationTable`, `personTimeTable` | `.processData`, `.calculateTimeToEventMetrics` |
| Group variable | `groupVar` | Group Variable | `groupComparisonTable`, `groupComparisonTest`, plots | `.processData`, `.generateGroupComparison` |
| Input type | `inputType` | Input type | all | `.validateData`, `.processData` |
| Unit of raw measurements (5 mm rule) | `measurementUnit` | Raw measurement unit | categories, TTR/DoR | `.processData`, `.categorizeRECIST` |
| Response category override | `responseCategoryVar` | Category Override (optional) | categories, rates, TTR/DoR | `.processData`, `.applyCategoryOverride`, `.calculateTimeToEventMetrics` |
| Confirmation markers (display only) | `confirmationVar` | Confirmation Status (optional) | `waterfallplot` | `.attachAnnotations` |
| Ongoing arrows | `ongoingVar` | Ongoing Status (optional) | `waterfallplot` | `.attachAnnotations` |
| Annotation tracks | `annotationVars` | Annotation Tracks | `waterfallplot` | `.annotationTrack` |
| **Plotting** | | | | |
| Sort by (best response, or patient ID shown on the x axis in natural order: PT2 before PT10) | `sortBy` | Sort by | `waterfallplot` | `.waterfallplot` |
| Sort direction (conventional: worst on the left) | `sortDirection` | Sort direction | `waterfallplot` | `.waterfallplot` |
| RECIST threshold lines | `showThresholds` | RECIST thresholds | `waterfallplot`, `spiderplot` | `.waterfallplot`, `.spiderplot` |
| Large-change labels | `labelOutliers` | Large-change labels | `waterfallplot` | `.waterfallplot` |
| Median best response line | `showMedian` | Median response | `waterfallplot` | `.waterfallplot` |
| Bootstrap CI of the median | `showCI` | Bootstrap CI of the median | `waterfallplot` | `.waterfallplot` |
| Minimum response for labels | `minResponseForLabel` | Minimum response for labels (percent) | `waterfallplot` | `.waterfallplot` |
| Color by | `colorBy` | Color by | `waterfallplot` | `.waterfallplot` |
| Color scheme | `colorScheme` | Color scheme | `waterfallplot` | `.waterfallplot`, `.generateGroupColors` |
| Bar transparency | `barAlpha` | Bar transparency | `waterfallplot` | `.waterfallplot` |
| Bar width | `barWidth` | Bar width | `waterfallplot` | `.waterfallplot` |
| Waterfall plot | `showWaterfallPlot` | Waterfall plot | `waterfallplot` | `.generateVisualizations` |
| Spider plot | `showSpiderPlot` | Spider plot | `spiderplot` | `.generateVisualizations`, `.spiderplot` |
| Spider plot color by | `spiderColorBy` | Spider plot color by | `spiderplot` | `.spiderplot` |
| Spider plot color scheme | `spiderColorScheme` | Spider plot color scheme | `spiderplot` | `.spiderplot`, `.generateGroupColors` |
| Time unit (labels only) | `timeUnitLabel` | Time unit | `spiderplot`, `clinicalMetrics`, `responseDurationTable` | `.spiderplot`, `.generateTablesAndResults` |
| Baseline reference line | `showBaseline` | Baseline (y = 0) line | `waterfallplot` | `.addBaseline` |
| Category labels above bars | `showCategoryLabels` | Response category above each bar | `waterfallplot` | `.waterfallplot` |
| Spider labels | `showSpiderLabels` | Patient ID labels on spider lines | `spiderplot` | `.spiderplot` |
| Random seed | `seed` | Random seed | `waterfallplot` (bootstrap CI) | `.waterfallplot` |
| **Clinical metrics** | | | | |
| Response categories table | — | Response Categories (threshold-based, not full RECIST v1.1) | `summaryTable` | `.calculateMetrics` |
| Clinical response metrics table | — | Clinical Response Metrics | `clinicalMetrics` | `.calculateMetrics`, `.calculatePersonTimeMetrics` |
| Additional confidence-interval table | `showConfidenceIntervals` | ORR/DCR confidence-interval table | `enhancedClinicalMetrics` | `.generateEnhancedClinicalMetrics` |
| Time to response and duration of response | `showResponseDuration` | Time-to-response & duration of response (KM) | `responseDurationTable` | `.calculateTimeToEventMetrics` |
| Person-time table (raw input with a time variable) | — | Person-Time Analysis | `personTimeTable` | `.calculatePersonTimeMetrics` |
| **Reporting & Guidance** | | | | |
| Copy-ready report | `generateCopyReadyReport` | Copy-ready report | `copyReadyReport` | `.generateReportsAndContent` |
| Clinical significance | `showClinicalSignificance` | Clinical significance context and glossary | `clinicalSignificance`, `clinicalGlossary` | `.generateClinicalSignificance` |
| Guided mode | `enableGuidedMode` | Guided analysis mode | `guidedAnalysis` | `.generateGuidedAnalysis` |
| Clinical summary | `showClinicalSummary` | Clinical summary | `clinicalSummary` | `.generateClinicalSummary` |
| About analysis | `showAboutAnalysis` | About this analysis | `aboutAnalysis` | `.generateAboutAnalysis` |
| Analysis explanations | `showExplanations` | Analysis explanations | `clinicalSummary`, `aboutAnalysis` | `.generateClinicalSummary`, `.generateAboutAnalysis` |
| **Data export** | | | | |
| Add response category to data | `addResponseCategory` | Response category column | `addResponseCategory` | `.generateReportsAndContent` |

The override switches to per-visit mode across the dataset when at least one patient
has distinct assessed post-baseline categories. NE alone does not trigger this change.
Check negative raw measurements before interpreting the results. They make the patient
unevaluable. A recognized per-visit category controls classification at
its visit. A supplied PD takes precedence when multiple categories are recorded at the same time.
Measured progression is considered at visits without a recognized category. Visits coded `NE`
(with or without a partial measurement) are excluded from nadir tracking, waterfall bars, DoR
censoring, and person-time. In percentage mode with a time variable, duplicate `time = 0` rows
are rejected and positive `time = 0` values are capped at the 100% baseline nadir. The numeric
cutoff stays keyed to the original patient ID values, including large numeric identifiers.

Repeated visit times within a patient raise a "Repeated visit times" notice that names
one-row-per-lesion data as the likely cause; it is a strong warning when more than half of the
patients have repeated times. Sum the target lesions per patient and visit before the analysis.
