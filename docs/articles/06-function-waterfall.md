# Vignette: Creating Waterfall Plots

## What a Waterfall Plot Is For

Each bar shows one patient’s best recorded change in tumor burden from
baseline. The plot shows the depth of shrinkage and growth alongside the
response rate. Review the evaluable and supplied patient counts too,
because a patient can have a response category without a measured bar.

`waterfall` takes either **percentage change already calculated**, or
**raw measurements over time** from which it calculates the change
itself and can additionally draw a spider plot.

In jamovi, open **File \> Open \> Data Library \> OncoPath** and load
**Waterfall Plot** for the percentage example or **Waterfall and Spider
Plot** for the repeated-measurement example. Select the saved analysis
in the results pane to inspect and change its options. To start from
scratch, choose **OncoPath \> Patient Follow-Up Plots \> Treatment
Response: Patient-Level Burden**.

## Percentage Input

The bundled `waterfall_percentage_basic` dataset has one row per patient
with the change already computed. Select **Percentage changes** and
assign `PatientID` to the patient identifier, `Response` to the response
value, and `Treatment` to the group variable. Leave the time variable
empty for this one-row-per-patient example. Percent change is entered as
`-35` for a 35% decrease. A column that holds the tumor size as a
percent of baseline (`65` for the same patient, `100` for no change)
must have 100 subtracted first; read as percent changes, such values
make every patient look as if the tumor grew, and the analysis warns
when no value is below zero.

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`OncoPath`](https://www.serdarbalci.com/OncoPath/)`)`\
\
[`data`](https://rdrr.io/r/utils/data.html)`(``waterfall_percentage_basic``, package ``=`` ``"OncoPath"``)`\
[`head`](https://rdrr.io/r/utils/head.html)`(``waterfall_percentage_basic``)`\
`#>   PatientID Response Treatment`\
`#> 1      PT01     -100    Drug A`\
`#> 2      PT02      -85    Drug A`\
`#> 3      PT03      -60    Drug A`\
`#> 4      PT04      -45    Drug A`

\
`res`` ``<-`` `[`waterfall`](https://www.serdarbalci.com/OncoPath/reference/waterfall.md)`(`\
`  data        ``=`` ``waterfall_percentage_basic``,`\
`  patientID   ``=`` ``"PatientID"``,`\
`  responseVar ``=`` ``"Response"``,`\
`  inputType   ``=`` ``"percentage"``,`\
`  sortBy      ``=`` ``"response"``,`\
\
`  groupVar                 ``=`` ``"Treatment"``,  ``# ORR/DCR by arm, with Fisher's exact test`\
`  colorBy                  ``=`` ``"group"``,      ``# jamovi auto-switches this when Group Variable is set`\
`  showThresholds           ``=`` ``TRUE``,   ``# the -30% and +20% threshold lines`\
`  showMedian               ``=`` ``TRUE``,`\
`  labelOutliers            ``=`` ``TRUE``,`\
`  showCategoryLabels       ``=`` ``TRUE``,   ``# CR/PR/SD/PD above each bar`\
`  showClinicalSignificance ``=`` ``TRUE``,`\
`  showConfidenceIntervals  ``=`` ``TRUE``    ``# CIs on ORR and DCR`\
`)`

### Response Categories (threshold-based, not full RECIST v1.1)

     category n percent
           CR 1    5.0%
           PR 6   30.0%
           SD 9   45.0%
           PD 4   20.0%

### Clinical Metrics, With Uncertainty

                            metric value ci_lower ci_upper
     Objective Response Rate (ORR) 35.0%     15.4     59.2
        Disease Control Rate (DCR) 80.0%     56.3     94.3

An ORR of 35% in 20 patients has a 95% exact binomial interval of 15.4%
to 59.2%. **ORR/DCR confidence-interval table**
(`showConfidenceIntervals`) controls the extra interval table. The
headline Clinical Response Metrics retain their intervals in either
setting.

The interpretation text that accompanies these figures is deliberately
hedged (“There is no universal benchmark: compare them with the response
rate expected in your tumor type and treatment setting”). A 35% ORR
means something different in pancreatic cancer than in melanoma, and the
analysis has no way to know which you are looking at.

With `groupVar = "Treatment"` the rates are also given per arm. Drug A
has ORR 70% (95% CI 34.8–93.3%) and DCR 100%. Drug B has ORR 0% (95% CI
0.0–30.8%) and DCR 60%. The two exploratory Fisher tests give unadjusted
p-values of 0.003 for ORR and 0.087 for DCR. The module leaves the ORR
odds ratio unreported when one arm has no responder. Each comparison
uses one observation per evaluable patient and a single group per
patient.

These exploratory categories use one percent change per patient. A
complete RECIST v1.1 assessment also considers lesion selection and
summation, non-target disease, new lesions and protocol-defined
confirmation. A patient with a CR, PR, SD or PD category is
response-evaluable. ORR is (CR + PR) divided by that count, and DCR also
includes SD in the numerator. When any patient is unevaluable, the
Clinical Response Metrics add rates over all supplied patients with an
ID, counting unevaluable patients as without a response or disease
control. For a trial, use the population and missing-assessment rules
defined in its protocol and analysis plan.

## Raw Longitudinal Input and the Spider Plot

With repeated measurements per patient, give `waterfall` the time
variable and set `inputType = "raw"`. It computes the change from
baseline itself and can draw a spider plot of the individual
trajectories alongside the waterfall.

For the bundled example, assign `PatientID`, `Measurement`, and `Time`
to the identifier, response value, and time variable. Select **Raw
measurements**, **Millimeters (mm)** for the measurement unit, and
**Months** for the time label. Turn on **Spider plot** and
**Time-to-response & duration of response (KM)**. Each patient needs one
time-zero baseline row with a positive measurement and one row per
follow-up visit. If your source lists several target lesions per visit,
prepare a consistent patient-level sum before importing it.

\
[`data`](https://rdrr.io/r/utils/data.html)`(``waterfall_raw_longitudinal``, package ``=`` ``"OncoPath"``)`\
[`head`](https://rdrr.io/r/utils/head.html)`(``waterfall_raw_longitudinal``, ``4``)`\
`#>   PatientID Time Measurement`\
`#> 1      PT01    0          50`\
`#> 2      PT01    2          30`\
`#> 3      PT01    4          25`\
`#> 4      PT01    6          20`\
\
`res_spider`` ``<-`` `[`waterfall`](https://www.serdarbalci.com/OncoPath/reference/waterfall.md)`(`\
`  data        ``=`` ``waterfall_raw_longitudinal``,`\
`  patientID   ``=`` ``"PatientID"``,`\
`  responseVar ``=`` ``"Measurement"``,`\
`  timeVar     ``=`` ``"Time"``,`\
`  inputType   ``=`` ``"raw"``,`\
`  measurementUnit ``=`` ``"mm"``,           ``# unspecified | mm | cm; enables the 5 mm rule`\
\
`  showWaterfallPlot    ``=`` ``TRUE``,`\
`  showSpiderPlot       ``=`` ``TRUE``,`\
`  timeUnitLabel        ``=`` ``"months"``,  ``# generic | days | weeks | months | years`\
`  showSpiderLabels     ``=`` ``TRUE``,      ``# label each line with its patient ID`\
`  showResponseDuration ``=`` ``TRUE``       ``# time-to-response and duration-of-response table`\
`)`

With these data: CR 1, PR 10, SD 4, PD 0, so ORR 73.3% (95% CI
44.9-92.2%) and DCR 100% (78.2-100%); median time to first response 4
months; the Kaplan-Meier median duration of response is not reached (no
responder progressed by month 6).

With a time variable, best change is the smallest post-baseline change
through the first progression. At visits where progression is derived
from measurements, the algorithm looks for at least 20% growth from the
nadir (the smallest burden so far). Selecting **mm** or **cm** adds a 5
mm absolute increase requirement. The algorithm also treats regrowth
from zero burden as progression. Interpreting reappearance under RECIST
requires the overall disease status and, for lymph nodes, the short-axis
size. A threshold-derived CR requires zero burden here, while RECIST CR
can include normal-sized target nodes. [RECIST Committee
clarification](https://pmc.ncbi.nlm.nih.gov/articles/PMC5737828/).

`showResponseDuration` needs the time variable. The median time to first
response describes the responders with an identifiable response time.
Duration starts at that first qualifying response and ends at
progression. Otherwise it is censored at the last adequate assessment. A
supplied time-varying PD can mark progression at a visit. An NE visit
(with or without a partial measurement) is excluded from nadir tracking,
waterfall bars, DoR censoring, and person-time. One static best-response
category supplies no event time by itself. Deaths without recorded
progression contribute only through the last adequate assessment. Trial
endpoints that count death as an event require death dates and
protocol-defined censoring rules. “Not reached” means the estimated
Kaplan–Meier curve does not reach 50% over observed follow-up. Missing
scans and treatment discontinuation can violate the assumption of
independent censoring.

DCR uses each patient’s best category and imposes no minimum duration of
stable disease; it is not disease control at a fixed landmark. The
adapted thresholds are described in the [RECIST Working Group
guidance](https://recist.eortc.org/recist-1-1/).

## Options Worth Knowing About

Several of these were undocumented until now.

| Option | Default | What it does |
|----|----|----|
| `sortDirection` | `"conventional"` | `"conventional"` puts the worst response (largest growth) on the left and the best (deepest shrinkage) on the right, as in most published figures. `"reverse"` flips it. (Not `"decreasing"` — that value is rejected.) |
| `showBaseline` | `TRUE` | The Y = 0 reference line |
| `showCategoryLabels` | `FALSE` | Response category above each bar |
| `confirmationVar` | — | A column marking which responses were confirmed on a later scan. It draws a marker on each bar only; ORR and DCR do not change. To count only confirmed responses, supply confirmed categories through `responseCategoryVar` |
| `ongoingVar` | — | A yes/no column marking patients still on treatment (TRUE, non-zero, or yes/y/true/on/ongoing/1; the last recorded value is used). Any other value counts as not ongoing, so do not put a treatment-arm column here |
| `responseCategoryVar` | — | Use an investigator-assigned CR/PR/SD/PD or NE for the patient’s category. When categories vary within at least one patient across post-baseline visits, the module treats the column as per-visit. A recognized visit category takes precedence at that visit. For a visit without a recognized category, progression can still be derived from its measurement. If all patients’ categories are constant, the column is treated as patient-level. |
| `annotationVars` | — | Extra tracks drawn below the bars (mutation status, prior lines, and so on) |
| `showResponseDuration` | `FALSE` | Time-to-response and duration-of-response; needs `timeVar` |
| `showSpiderLabels` | `FALSE` | Patient ID on each spider line |
| `timeUnitLabel` | `"generic"` | The unit of the time variable, used in plot/metric labels and in the `responseDurationTable` and `personTimeTable` details/notes |
| `showClinicalSignificance` | `FALSE` | A panel stating the range of ORR and DCR compatible with the data and a sample-size note, plus a glossary of terms |
| `showConfidenceIntervals` | `TRUE` | Additional ORR/DCR interval table. Clinical Response Metrics retain their intervals. |
| `generateCopyReadyReport` | `FALSE` | A paste-ready results paragraph |
| `showExplanations` | `FALSE` | Shows both the clinical summary and the About panel |
| `enableGuidedMode` | `FALSE` | Step-by-step prompts for first-time users |

Supply one row per patient and visit. If duplicate rows at a visit have
conflicting supplied categories, PD takes precedence at that visit.
Review the duplicates before interpreting the response and duration
estimates.

## A Caveat on Sorting

Sorting by response is what makes the figure readable, and it is also
what makes it easy to over-read. The bars are ordered by outcome, so any
left-to-right pattern in an annotation track below them is a consequence
of that ordering, not evidence of association. If you want to test
whether a biomarker predicts response, test it — do not read it off the
waterfall.
