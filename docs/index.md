# OncoPath

**Oncology and pathology analyses for jamovi and R**

[![Project Status:
Active](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active)
[![GitHub
release](https://img.shields.io/github/release/sbalci/OncoPath.svg)](https://github.com/sbalci/OncoPath/releases/)
[![GitHub
issues](https://img.shields.io/github/issues/sbalci/OncoPath.svg)](https://github.com/sbalci/OncoPath/issues)
[![jamovi
Module](https://img.shields.io/badge/jamovi-module-brightgreen.svg?logo=jamovi)](https://www.jamovi.org/)
[![Documentation](https://img.shields.io/badge/docs-pkgdown-blue.svg)](https://www.serdarbalci.com/OncoPath/)

------------------------------------------------------------------------

**OncoPath 1.2.0** provides five analyses for
[jamovi](https://www.jamovi.org) and R. It is part of the [ClinicoPath
project](https://github.com/sbalci/ClinicoPathJamoviModule). Use these
tools for research and teaching. Clinical decisions and trial endpoints
need independent review under the applicable protocol.

**New to OncoPath?** Open a [guided jamovi
workbook](https://www.serdarbalci.com/OncoPath/GUI_EXAMPLES.md) or
follow the [R examples](#examples-in-r). If you have saved analyses from
an earlier version, rerun them and check the denominators, model
settings and notes. The [release
notes](https://www.serdarbalci.com/OncoPath/news/index.html) describe
the changes in 1.2.0.

### Before interpreting a saved analysis

- Verify the case and patient identifiers, especially in paired-modality
  studies. Import long identifiers as text to preserve all digits and
  leading zeros.
- In response analyses, distinguish one best-response label per patient
  from labels recorded at successive visits. Check the assessment times
  and the ORR denominator.
- Check the number of studies or cases behind each estimate. A missing
  confidence interval or asymmetry test can mean the data have no
  residual variation. Review the corresponding note before reusing the
  generated text.

## Choose an analysis

The links open step-by-step tutorials. In jamovi, start under **Analyses
→ OncoPath**.

| Your data | Menu subgroup and analysis | R function |
|----|----|----|
| Patient intervals, milestones and recorded responses | Patient Follow-Up Plots → [Swimmer Plot](https://www.serdarbalci.com/OncoPath/articles/swimmerplot-unified-comprehensive.html) | [`swimmerplot()`](https://www.serdarbalci.com/OncoPath/reference/swimmerplot.md) |
| Signed percent changes or repeated measurements of tumor burden | Patient Follow-Up Plots → [Treatment Response: Patient-Level Burden](https://www.serdarbalci.com/OncoPath/articles/06-function-waterfall.html) | [`waterfall()`](https://www.serdarbalci.com/OncoPath/reference/waterfall.md) |
| One diagnostic 2×2 table per independent study | Meta-Analysis → [Diagnostic Test Meta-Analysis for Pathology](https://www.serdarbalci.com/OncoPath/articles/diagnosticmeta-comprehensive.html) | [`diagnosticmeta()`](https://www.serdarbalci.com/OncoPath/reference/diagnosticmeta.md) |
| One continuous immunohistochemistry (IHC) marker in several regions of each case | IHC Analysis → [IHC Heterogeneity Analysis](https://www.serdarbalci.com/OncoPath/articles/ihcheterogeneity-comprehensive.html) | [`ihcheterogeneity()`](https://www.serdarbalci.com/OncoPath/reference/ihcheterogeneity.md) |
| Different readers scoring the same specimens, including decisions at a cutoff | Agreement → [Pathology Interrater Reliability](https://www.serdarbalci.com/OncoPath/articles/pathagreement-comprehensive.html) | [`pathagreement()`](https://www.serdarbalci.com/OncoPath/reference/pathagreement.md) |

## Installation

### In jamovi

Use jamovi **2.7.27 or later**. Open **Modules → jamovi library**. If
OncoPath is listed, search for **OncoPath** and choose **Install**. If
you have a `.jmo` file from a [GitHub
release](https://github.com/sbalci/OncoPath/releases/), choose
**Sideload** and select the file.

### In R

The GitHub command installs the current source. Check the installed
version before comparing your results with the 1.2.0 examples.

\
`# install.packages("remotes")`\
`remotes``::`[`install_github`](https://remotes.r-lib.org/reference/install_github.html)`(``"sbalci/OncoPath"``)`\
[`packageVersion`](https://rdrr.io/r/utils/packageDescription.html)`(``"OncoPath"``)`

## Try the jamovi examples

Open **☰ → Open → Data Library → OncoPath**. Select a saved analysis in
the results pane to inspect its variable assignments. Use **Save As**
before changing settings. Seven workbooks contain 13 saved analyses of
synthetic data. The [workbook
guide](https://www.serdarbalci.com/OncoPath/GUI_EXAMPLES.md) explains
the saved setups and what to change first.

| Workbook | What to try |
|----|----|
| **Swimmer Plot Analysis** | Inspect four milestones and the glossary in the first analysis. In the second, compare the marker times with `FollowUpStatus` and read the follow-up estimate in the copy-ready text. |
| **Waterfall Plot** | Find PT07 at −30% and PT17 at +20%. Toggle the category labels. The arm colors and response counts should stay the same. |
| **Waterfall and Spider Plot** | Trace PT15 across four visits. Toggle **Median response** to locate the median best change. Then find the time to first response in the duration table. |
| **Diagnostic Test Meta-Analysis** | Read the methodology for the 95% random-effects model, then change the 90% fixed-effects fit to 95%. Holding the model fixed isolates the effect of the confidence level. |
| **IHC Heterogeneity** | Compare four biopsies with the whole section. Then open the region-only analysis and see which pairs the summary compares. |
| **Pathology Interrater Style Clustering** | Compare unanimity, majority consensus and pairwise agreement across 12 readers. For readers A and B, switch from quadratic weights to unweighted kappa. |
| **IHC Reader Reproducibility (Clinical Cutoff)** | Inspect the generated R code for the numeric, ordinal and binary workflows. Narrow the numeric band from 5 to 2 and check the near-cutoff sample size. For binary calls distinguish a recorded indeterminate result from a missing reading. |

## Examples in R

Run the blocks in order after installing the package. Each function
accepts a data frame and column names as strings. Use `$asDF` to extract
a result table. The R datasets and jamovi workbooks are separate
teaching examples. **The longitudinal waterfall measurements differ, and
only the swimmer workbook supplies `FollowUpStatus`.** Use
`data(package = "OncoPath")` for the full list, including
`diagnostic_studies` and `histopathology`.

### Patient timelines and recorded response

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`OncoPath`](https://www.serdarbalci.com/OncoPath/)`)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"swimmerplot_sample"``, package ``=`` ``"OncoPath"``)`\
`swim`` ``<-`` `[`swimmerplot`](https://www.serdarbalci.com/OncoPath/reference/swimmerplot.md)`(`\
`  data ``=`` ``swimmerplot_sample``, patientID ``=`` ``"PatientID"``,`\
`  startTime ``=`` ``"StartTime"``, endTime ``=`` ``"EndTime"``, timeUnit ``=`` ``"months"``,`\
`  responseVar ``=`` ``"Response"``, showGlossary ``=`` ``TRUE``,`\
`  milestone1Date ``=`` ``"Surgery"``, milestone2Date ``=`` ``"TreatmentStart"``,`\
`  milestone3Date ``=`` ``"ResponseAssessment"``, milestone4Date ``=`` ``"Progression"`\
`)`\
`swim``$``advancedMetrics``$``asDF``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"metric_value"``, ``"metric_unit"``)``]`\
`#>                    metric_value         metric_unit`\
`#> "median_followup"        19.500              months`\
`#> "iqr"                     7.500              months`\
`#> "person_time"           391.000 months (cumulative)`\
`#> "followup_density"        5.115      per 100 months`\
`#> "orr"                    55.000             percent`\
`#> "dcr"                    85.000             percent`

The median observed interval is 19.5 months. In the second jamovi
analysis, `Yes` indicates an event and `No` indicates right censoring.
This permits a reverse Kaplan–Meier estimate of 23 months (set
`censorVar = "FollowUpStatus"` and `censorCoding = "yes_event"` on the
workbook data). `EventType` and `EventTime` locate plot markers. They
cannot supply the follow-up status.

The objective response rate (ORR) counts complete and partial responses
(CR and PR). The disease control rate (DCR) adds stable disease (SD).
This example has 11/20 responders and 17/20 patients with disease
control. Swimmer uses the recorded categories. Its rate denominator
includes all patients with retained timelines, including those with
missing or non-evaluable responses. Check any warnings about
unrecognized response labels. The response-evaluable subset includes
patients with an assessed category. Response availability alone tells
you nothing about adherence to the study protocol.

### Waterfall from one percent change per patient

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"waterfall_percentage_basic"``, package ``=`` ``"OncoPath"``)`\
`wf`` ``<-`` `[`waterfall`](https://www.serdarbalci.com/OncoPath/reference/waterfall.md)`(`\
`  data ``=`` ``waterfall_percentage_basic``, patientID ``=`` ``"PatientID"``,`\
`  responseVar ``=`` ``"Response"``, inputType ``=`` ``"percentage"``,`\
`  groupVar ``=`` ``"Treatment"``, colorBy ``=`` ``"group"``, showCategoryLabels ``=`` ``TRUE`\
`)`\
`wf``$``summaryTable``$``asDF``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"category"``, ``"n"``)``]`\
`#>             category n`\
`#> "recist_CR"       CR 1`\
`#> "recist_PR"       PR 6`\
`#> "recist_SD"       SD 9`\
`#> "recist_PD"       PD 4`

Enter `-35` for a 35% decrease. Among 20 evaluable patients, one CR and
six PRs give an ORR of 35%. Adding nine SD cases gives a DCR of 80%.
Inspect the exact binomial intervals in
`wf$enhancedClinicalMetrics$asDF`.

Waterfall uses evaluable patients for its primary rates. When the
denominators differ, the additional all-patient ORR and DCR rows count
excluded and non-evaluable patients with an ID in the denominator only.
Check the exclusions before comparing rates across studies.

### Waterfall and spider plots from repeated measurements

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"waterfall_raw_longitudinal"``, package ``=`` ``"OncoPath"``)`\
`wf_raw`` ``<-`` `[`waterfall`](https://www.serdarbalci.com/OncoPath/reference/waterfall.md)`(`\
`  data ``=`` ``waterfall_raw_longitudinal``, patientID ``=`` ``"PatientID"``,`\
`  responseVar ``=`` ``"Measurement"``, timeVar ``=`` ``"Time"``,`\
`  inputType ``=`` ``"raw"``, measurementUnit ``=`` ``"mm"``, timeUnitLabel ``=`` ``"months"``,`\
`  showSpiderPlot ``=`` ``TRUE``, spiderColorBy ``=`` ``"response"``,`\
`  showMedian ``=`` ``TRUE``, showResponseDuration ``=`` ``TRUE`\
`)`\
`wf_raw``$``responseDurationTable``$``asDF``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"metric"``, ``"value"``)``]`\
`#>                                                 metric value`\
`#> "ttr"              Median time to first response (TTR)     4`\
`#> "dor_naive"        Median duration of response (naive)     2`\
`#> "dor_km"    Median duration of response (Kaplan-Meier)    NA`

Use one burden measurement per patient per visit and one positive
baseline at time zero. The **R data** give 11/15 responders (73.3%) and
a median time to first response of four months among responders. The
**jamovi workbook** gives 12/15 (80%) and two months. In the workbook,
PT15 falls from 52 to 31.2 mm, then rises to 36.4 and 62.4 mm. The
earlier response still counts after progression. Neither dataset reaches
the Kaplan–Meier median duration of response. The table shows `NA` for
an unreached median. The naive median treats censored times as complete.

- With raw mm or cm input, progression from a positive nadir requires a
  rise of at least 20% **and** 5 mm. Percent change alone cannot
  establish the absolute increase. The module treats regrowth from zero
  as progression.
- Treatment Response summarizes patient-level burden with thresholds
  adapted from RECIST v1.1. Trial endpoints require additional
  lesion-level, confirmation and follow-up rules. Here, a calculated CR
  requires zero burden. [RECIST](https://recist.eortc.org/recist-1-1/)
  can allow residual target lymph nodes with short axes below 10 mm.
  Review nodal findings, new lesions, non-target disease and required
  confirmation separately. A confirmation marker alone does not change
  the rates.
- DCR uses best response without a minimum SD duration. Response
  duration ends at observed progression or is censored at the last
  adequate assessment. The analysis has no death input. Endpoints that
  count death as an event require separate analysis.
- A supplied response category can establish a response without dating
  its onset. Check how many responders contributed timing data. If even
  one onset is unknown, the cohort time in response per 100 person-time
  units is unavailable.

### Pool diagnostic accuracy studies

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"diagnosticmeta_test_categorical"``, package ``=`` ``"OncoPath"``)`\
`dta`` ``<-`` `[`diagnosticmeta`](https://www.serdarbalci.com/OncoPath/reference/diagnosticmeta.md)`(`\
`  data ``=`` ``diagnosticmeta_test_categorical``, study ``=`` ``"study"``,`\
`  true_positives ``=`` ``"true_positives"``, false_positives ``=`` ``"false_positives"``,`\
`  false_negatives ``=`` ``"false_negatives"``, true_negatives ``=`` ``"true_negatives"``,`\
`  method ``=`` ``"reml"``, confidence_level ``=`` ``95``,`\
`  covariate ``=`` ``"imaging_modality"``, meta_regression ``=`` ``TRUE``,`\
`  heterogeneity_analysis ``=`` ``TRUE``, hsroc_analysis ``=`` ``TRUE``,`\
`  publication_bias ``=`` ``TRUE``, show_methodology ``=`` ``TRUE`\
`)`\
`dta``$``bivariateresults``$``asDF``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"parameter"``, ``"estimate"``, ``"ci_lower"``, ``"ci_upper"``)``]`\
`#>                               parameter   estimate   ci_lower   ci_upper`\
`#> "sensitivity"        Pooled Sensitivity 81.6715044 76.6262483 85.8291338`\
`#> "specificity"        Pooled Specificity 89.1922603 85.7281297 91.8950560`\
`#> "plr"         Positive Likelihood Ratio  7.5567608  5.5951645 10.2060690`\
`#> "nlr"         Negative Likelihood Ratio  0.2054942  0.1584054  0.2665811`\
`#> "dor"             Diagnostic Odds Ratio 36.7735898 22.5938013 59.8525626`

Choose one threshold and one independent 2×2 table per cohort. The
bivariate model pools sensitivity and specificity, displayed as
percentages. Compare their confidence intervals with prediction
intervals for a similar new study. Check sparse cells and the covariate
coding before interpreting a study-level moderator. Deeks’ test assesses
funnel asymmetry, which can have several causes. A study with a missing
covariate can contribute to the pooled analysis while the regression
omits it. Compare the two study counts before interpreting the model.

Use the [likelihood ratio](https://www.bmj.com/content/329/7458/168) for
the observed test result to multiply pretest **odds**. The diagnostic
odds ratio summarizes LR+ divided by LR−. Predictive values here use
pooled point estimates and an assumed prevalence, without propagating
uncertainty.

### Compare regional IHC measurements

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"ihcheterogeneity_test"``, package ``=`` ``"OncoPath"``)`\
`ihc`` ``<-`` `[`ihcheterogeneity`](https://www.serdarbalci.com/OncoPath/reference/ihcheterogeneity.md)`(`\
`  data ``=`` ``ihcheterogeneity_test``, wholesection ``=`` ``"wholesection"``,`\
`  biopsy1 ``=`` ``"biopsy1"``, biopsy2 ``=`` ``"biopsy2"``,`\
`  biopsy3 ``=`` ``"biopsy3"``, biopsy4 ``=`` ``"biopsy4"``,`\
`  spatial_id ``=`` ``"spatial_id"``, compareCompartments ``=`` ``TRUE``,`\
`  compartmentTests ``=`` ``TRUE``, bias_margin ``=`` ``5``, showGlossary ``=`` ``TRUE`\
`)`\
`ihc``$``samplingbiastable``$``asDF``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"comparison"``, ``"n"``, ``"mean_diff"``, ``"loa_lower"``, ``"loa_upper"``)``]`\
`#>                         comparison  n  mean_diff  loa_lower loa_upper`\
`#> 1             biopsy1 vs reference 50 -0.7617824 -18.857950 17.334385`\
`#> 2             biopsy2 vs reference 50 -0.6782372 -20.064579 18.708105`\
`#> 3             biopsy3 vs reference 50 -0.3487717 -15.302496 14.604952`\
`#> 4             biopsy4 vs reference 48 -1.5117322 -17.304938 14.281473`\
`#> 5 Mean of all regions vs reference 48 -0.8913060  -8.905067  7.122455`

The mean of all regions requires all four biopsies, available in 48 of
50 cases. For incomplete panels, compare the copy-ready methods with the
table notes. A pair needs at least three shared measurements for the
paired difference analysis. `bias_margin = 5` means 5% of the comparison
mean. For biopsy 4 the mean bias is −2.6% of that mean, but the 90%
interval extends to −6.0%. Equivalence at this margin remains
inconclusive. Read the limits of agreement in the original units to
assess individual differences. High correlation alone cannot establish
interchangeability. Choose a margin for your application before looking
at the results.

### Compare pathologists and explore rating patterns

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"pathagreement_clustering"``, package ``=`` ``"OncoPath"``)`\
`pa`` ``<-`` `[`pathagreement`](https://www.serdarbalci.com/OncoPath/reference/pathagreement.md)`(`\
`  data ``=`` ``pathagreement_clustering``, vars ``=`` ``LETTERS``[``1``:``12``]``, caseID ``=`` ``"Case_ID"``,`\
`  referenceStandard ``=`` ``"Reference"``, referenceType ``=`` ``"consensus"``,`\
`  kripp ``=`` ``TRUE``, krippMethod ``=`` ``"nominal"``, gwetAC ``=`` ``TRUE``, pabak ``=`` ``TRUE``,`\
`  consensus ``=`` ``TRUE``, consensus_method ``=`` ``"majority"``,`\
`  performClustering ``=`` ``TRUE``, nStyleGroups ``=`` ``3`\
`)`\
`pa``$``pabakTable``$``asDF``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"measure"``, ``"value"``, ``"standard_kappa"``, ``"adjusted_kappa"``)``]`\
`#>                           measure     value standard_kappa adjusted_kappa`\
`#> "overall" Pairwise agreement (Po) 0.7102273        0.54938        0.56534`

All 12 readers agree on 11 of 80 cases. Pairwise agreement is 71.0%, and
79 cases have a majority. Compare Fleiss’ kappa with Gwet’s AC1
(`pa$gwetACTable$asDF`) and the prevalence-adjusted, bias-adjusted kappa
(PABAK). They use different models for chance agreement. Review the
category counts alongside the coefficients. For ordinal analyses, set
the levels in clinical order. Style groups describe these readers’
rating patterns. The expert consensus comparator is separate from the
majority vote calculated from the panel. **Rater disagreement with
consensus** compares category use with other readers. A reader can
disagree with peers and agree with the disease reference.

### Compare readers at a numeric cutoff

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"ihc_reader_reproducibility"``, package ``=`` ``"OncoPath"``)`\
`pa_cutoff`` ``<-`` `[`pathagreement`](https://www.serdarbalci.com/OncoPath/reference/pathagreement.md)`(`\
`  data ``=`` ``ihc_reader_reproducibility``, readerWorkflow ``=`` ``"numeric_cutoff"``,`\
`  readerScores ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"score1"``, ``"score2"``, ``"score3"``)``,`\
`  clinicalCutoff ``=`` ``"50"``, positiveRule ``=`` ``"ge"``, nearCutoffWidth ``=`` ``"5"``,`\
`  referenceStandard ``=`` ``"reference"``, referenceType ``=`` ``"disease"``,`\
`  referencePositive ``=`` ``"Present"``, referenceNegative ``=`` ``"Absent"``,`\
`  readerPopulation ``=`` ``"both"``, caseID ``=`` ``"case_id"``, readerCluster ``=`` ``"patient_id"``,`\
`  readerBootstrap ``=`` ``TRUE``, bootstrapSamples ``=`` ``500``, seed ``=`` ``42``, readerCode ``=`` ``TRUE`\
`)`\
`accuracy`` ``<-`` ``pa_cutoff``$``readerAccuracyTable``$``asDF`\
`score1_sensitivity`` ``<-`` ``accuracy``[`\
`  ``accuracy``$``reader`` ``==`` ``"score1"`` ``&`` ``accuracy``$``metric`` ``==`` ``"Sensitivity"``,`\
`  `[`c`](https://rdrr.io/r/base/c.html)`(``"population"``, ``"n"``, ``"units"``, ``"numerator"``, ``"denominator"``, ``"estimate"``)`\
`]`\
`score1_sensitivity`\
`#>     population   n units numerator denominator  estimate`\
`#> "1"  available 174    90        61          86 0.7093023`\
`#> "4"     shared 162    84        59          78 0.7564103`

This simulation assumes a disease reference. With a cutoff of 50
inclusive, `score1` detects 61 of 86 positives among 174 available
specimens. The shared analysis requires the reference and all three
scores. It finds 59 of 78 positives among 162 specimens.
`readerPopulation = "both"` shows how the case mix changes. The
intervals resample patients, keeping each patient’s specimens together
and the selected readers fixed. If you enable metadata rows, select the
case ID column so that reader characteristics such as `META_experience`
stay out of the patient counts.

The pair table has a third denominator. Readers 1 and 2 both scored 168
specimens. Of these, 55 had **either** score between 45 and 55
inclusive. Check `pa_cutoff$cutoffAgreementTable$asDF` to compare
overall and near-cutoff discordance.

Use `referenceType = "disease"` only when the study establishes disease
status. With an expert consensus (`"consensus"`) or comparison method
(`"method"`), report agreement with that comparator. For binary calls,
positive and negative percent agreement use the comparator-positive and
comparator-negative groups respectively. See the [FDA guidance on
diagnostic test
comparisons](https://www.fda.gov/regulatory-information/search-fda-guidance-documents/statistical-guidance-reporting-results-studies-evaluating-diagnostic-tests-guidance-industry-and-fda).

## Documentation and support

- **Website** <https://www.serdarbalci.com/OncoPath/>
- **ClinicoPath project**
  <https://www.serdarbalci.com/ClinicoPathJamoviModule/>
- **Source code** <https://github.com/sbalci/OncoPath/>
- **Bug reports and feature requests**
  <https://github.com/sbalci/OncoPath/issues>

------------------------------------------------------------------------

## Citation

Please cite OncoPath when reporting results.

``` bibtex
@manual{balci2026oncopath,
  title  = {OncoPath: Oncology and Pathology Analyses for jamovi},
  author = {Serdar Balci},
  year   = {2026},
  note   = {R package and jamovi module version 1.2.0},
  url    = {https://www.serdarbalci.com/OncoPath/}
}
```

OncoPath has no DOI of its own. The ClinicoPath project, from which it
is distributed, is archived on Zenodo as
[10.5281/zenodo.3997188](https://doi.org/10.5281/zenodo.3997188).

## License

OncoPath is licensed under GPL (\>= 2). See the [GNU licenses
page](https://www.gnu.org/licenses/old-licenses/gpl-2.0.html). It
imports packages under other licenses, including `mada` (GPL-2 only),
`ggrepel` (GPL-3), `RColorBrewer` (Apache-2.0) and `ggswim` (MIT). Users
who redistribute OncoPath together with its dependencies should check
that the combination meets their licensing needs.
