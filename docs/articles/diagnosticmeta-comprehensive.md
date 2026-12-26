# Diagnostic Test Meta-Analysis for Pathology

## Introduction

Use this analysis to summarize sensitivity and specificity from
independent studies of the same diagnostic question. It supports the
following applications.

- **Immunohistochemistry (IHC) marker validation** across multiple
  studies
- **AI algorithm performance** meta-analysis\
- **Biomarker diagnostic accuracy** synthesis
- **Cross-study comparison** with heterogeneity analysis

## Why Meta-Analysis of Diagnostic Tests?

Individual diagnostic accuracy studies often have limited sample sizes
and may not be generalizable. Meta-analysis provides:

1.  **Precision**: Combining comparable, independent studies can improve
    precision
2.  **Pooled Estimates**: Sensitivity and specificity with model-based
    uncertainty that carries forward bias in the included studies
3.  **Heterogeneity Assessment**: Identifies variations between studies
4.  **Small-Study Effects**: Deeks’ test assesses funnel asymmetry,
    which does not establish publication bias
5.  **Clinical Interpretation**: Describes accuracy evidence for a
    specified population and threshold; implementation needs
    setting-specific validation

## Data Requirements

### Essential Variables

Your dataset must contain these core variables:

| Field                | Reference standard | Index test |
|----------------------|--------------------|------------|
| True positives (TP)  | Disease present    | Positive   |
| False positives (FP) | Disease absent     | Positive   |
| False negatives (FN) | Disease present    | Negative   |
| True negatives (TN)  | Disease absent     | Negative   |

Use a unique study identifier and a separate column for each of the four
counts. Each row needs at least one participant with disease and one
without disease.

### Optional Variables for Meta-Regression

- **Patient Population**: Disease stage, demographics
- **Technical Method**: Staining protocol, automation level
- **Geographic Region**: Population-specific factors
- **Publication Year**: Temporal trends

## Study independence and transportability

Use one prespecified 2×2 table per independent cohort at a clinically
interpretable threshold. Renaming overlapping cohorts does not make them
independent. Multiple readers, algorithms, thresholds or specimen
samples from the same patients need a method that models that
dependence; this module does not do so. Meta-regression is an
exploratory comparison of study-level covariates, not an adjusted
patient-level or causal comparison of tests.

The Reitsma analysis uses normal approximations on logit-transformed
study proportions. Sparse counts and continuity corrections can
materially affect its estimates and coverage; compare with a binomial
bivariate model when errors are rare. A confidence interval describes
uncertainty in the summary operating point, obtained by
back-transforming the estimated mean logits. A marginal prediction
interval also includes estimated between-study spread for a comparable
future study. It describes underlying accuracy and excludes the extra
sampling error in a future observed proportion. Neither validates a new
laboratory. PPV and NPV are plug-in calculations at the specified
prevalence, with no propagated uncertainty or local calibration. A
sensitivity or specificity p-value tests 50% for that margin; it does
not test overall chance discrimination or a clinically acceptable
threshold.

See the [Cochrane DTA Handbook, chapter
11](https://training.cochrane.org/sites/training.cochrane.org/files/public/uploads/resources/downloadable_resources/English/DTA_Handbook_v1/DTA%20Handbook%20Chapter%2011%20201312.pdf)
for interpretation of pooled accuracy and predictive values.

## Example Dataset

The ten rows below are synthetic and illustrate the data layout. The
saved jamovi workbook used later contains a separate set of 20 synthetic
studies.

\
`# Example diagnostic meta-analysis dataset`\
`diagnostic_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  study_name ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`    ``"Smith_2020"``, ``"Johnson_2021"``, ``"Zhang_2019"``, ``"Mueller_2020"``,`\
`    ``"Rodriguez_2021"``, ``"Tanaka_2020"``, ``"Brown_2019"``, ``"Lee_2021"``,`\
`    ``"Patel_2020"``, ``"Wilson_2021"`\
`  ``)``,`\
`  author ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`    ``"Smith et al."``, ``"Johnson et al."``, ``"Zhang et al."``, ``"Mueller et al."``,`\
`    ``"Rodriguez et al."``, ``"Tanaka et al."``, ``"Brown et al."``, ``"Lee et al."``,`\
`    ``"Patel et al."``, ``"Wilson et al."`\
`  ``)``,`\
`  year ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``2020``, ``2021``, ``2019``, ``2020``, ``2021``, ``2020``, ``2019``, ``2021``, ``2020``, ``2021``)``,`\
`  true_positives ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``47``, ``126``, ``19``, ``36``, ``130``, ``84``, ``58``, ``91``, ``42``, ``103``)``,`\
`  false_positives ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``101``, ``272``, ``12``, ``78``, ``211``, ``68``, ``89``, ``134``, ``56``, ``142``)``,`\
`  false_negatives ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``9``, ``51``, ``10``, ``3``, ``19``, ``2``, ``12``, ``8``, ``7``, ``15``)``,`\
`  true_negatives ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``738``, ``1543``, ``192``, ``276``, ``959``, ``89``, ``328``, ``421``, ``237``, ``496``)``,`\
`  patient_population ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`    ``"mixed"``, ``"early_stage"``, ``"advanced"``, ``"mixed"``, ``"early_stage"``, `\
`    ``"advanced"``, ``"mixed"``, ``"early_stage"``, ``"advanced"``, ``"mixed"`\
`  ``)``,`\
`  staining_method ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`    ``"automated"``, ``"manual"``, ``"automated"``, ``"manual"``, ``"automated"``,`\
`    ``"manual"``, ``"automated"``, ``"manual"``, ``"automated"``, ``"manual"`\
`  ``)`\
`)`\
\
`# Display the dataset`\
`knitr``::`[`kable`](https://rdrr.io/pkg/knitr/man/kable.html)`(``diagnostic_data``[``, ``1``:``7``]``, `\
`             caption ``=`` ``"Example Diagnostic Test Meta-Analysis Dataset"``)`

| study_name | author | year | true_positives | false_positives | false_negatives | true_negatives |
|:---|:---|---:|---:|---:|---:|---:|
| Smith_2020 | Smith et al. | 2020 | 47 | 101 | 9 | 738 |
| Johnson_2021 | Johnson et al. | 2021 | 126 | 272 | 51 | 1543 |
| Zhang_2019 | Zhang et al. | 2019 | 19 | 12 | 10 | 192 |
| Mueller_2020 | Mueller et al. | 2020 | 36 | 78 | 3 | 276 |
| Rodriguez_2021 | Rodriguez et al. | 2021 | 130 | 211 | 19 | 959 |
| Tanaka_2020 | Tanaka et al. | 2020 | 84 | 68 | 2 | 89 |
| Brown_2019 | Brown et al. | 2019 | 58 | 89 | 12 | 328 |
| Lee_2021 | Lee et al. | 2021 | 91 | 134 | 8 | 421 |
| Patel_2020 | Patel et al. | 2020 | 42 | 56 | 7 | 237 |
| Wilson_2021 | Wilson et al. | 2021 | 103 | 142 | 15 | 496 |

Example Diagnostic Test Meta-Analysis Dataset {.table}

### Data Validation

Before analysis, verify:

- ✅ No missing values in TP, FP, FN, TN columns
- ✅ All values are non-negative integers\
- ✅ Each study has complete 2×2 table data
- ✅ At least 3 studies with valid data
- ✅ Study identifiers are unique, one 2×2 table per independent study

\
`# Calculate basic statistics for validation`\
`diagnostic_data``$``sample_size`` ``<-`` `[`with`](https://rdrr.io/r/base/with.html)`(``diagnostic_data``, `\
`  ``true_positives`` ``+`` ``false_positives`` ``+`` ``false_negatives`` ``+`` ``true_negatives``)`\
\
`diagnostic_data``$``sensitivity`` ``<-`` `[`with`](https://rdrr.io/r/base/with.html)`(``diagnostic_data``,`\
`  ``true_positives`` ``/`` ``(``true_positives`` ``+`` ``false_negatives``)``)`\
\
`diagnostic_data``$``specificity`` ``<-`` `[`with`](https://rdrr.io/r/base/with.html)`(``diagnostic_data``,`\
`  ``true_negatives`` ``/`` ``(``true_negatives`` ``+`` ``false_positives``)``)`\
\
`# Summary statistics`\
`summary_stats`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  Study ``=`` ``diagnostic_data``$``study_name``,`\
`  N ``=`` ``diagnostic_data``$``sample_size``,`\
`  Sensitivity ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(``diagnostic_data``$``sensitivity``, ``3``)``,`\
`  Specificity ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(``diagnostic_data``$``specificity``, ``3``)`\
`)`\
\
`knitr``::`[`kable`](https://rdrr.io/pkg/knitr/man/kable.html)`(``summary_stats``, `\
`             caption ``=`` ``"Individual Study Performance Metrics"``)`

| Study          |    N | Sensitivity | Specificity |
|:---------------|-----:|------------:|------------:|
| Smith_2020     |  895 |       0.839 |       0.880 |
| Johnson_2021   | 1992 |       0.712 |       0.850 |
| Zhang_2019     |  233 |       0.655 |       0.941 |
| Mueller_2020   |  393 |       0.923 |       0.780 |
| Rodriguez_2021 | 1319 |       0.872 |       0.820 |
| Tanaka_2020    |  243 |       0.977 |       0.567 |
| Brown_2019     |  487 |       0.829 |       0.787 |
| Lee_2021       |  654 |       0.919 |       0.759 |
| Patel_2020     |  342 |       0.857 |       0.809 |
| Wilson_2021    |  756 |       0.873 |       0.777 |

Individual Study Performance Metrics {.table}

## Statistical Methods

### Bivariate Random-Effects Model

The default **bivariate random-effects model** (Reitsma et al.)
estimates a summary operating point for the included studies.

- Jointly analyzes sensitivity and specificity
- Accounts for the between-study correlation between them
- Gives a summary ROC curve; when studies use different positivity
  thresholds, read the curve and the prediction region rather than the
  single pooled point
- Provides pooled estimates with confidence intervals

The implementation fits logit sensitivity and logit false-positive rate
jointly. Specificity is one minus the false-positive rate, so the
endpoints reverse when converting its interval. A joint prediction
region on the ROC plot and two separate prediction intervals answer
different questions. The region describes plausible pairs. Each interval
describes a single margin.

### Holling Proportional-Hazards Summary ROC

The optional [`mada::phm()`](https://rdrr.io/pkg/mada/man/phm.html)
analysis uses the proportional-hazards relation `u^theta = p`, where `p`
is sensitivity and `u` is the false-positive rate. It reports:

- **theta**: SROC shape parameter. A value of 1 corresponds to the
  chance diagonal
- **tau-squared**: Estimated between-study variance of theta
- **AUC**: Area under the fitted Lehmann curve, equal to 1 / (1 + theta)

This model uses adjusted profile maximum likelihood. The **Summary ROC
plot** uses the Reitsma bivariate model for its curve, summary point and
regions. Compare the Holling estimate with the observed study points. An
AUC below 0.5 places the fitted curve below the diagonal. Assess the
model’s fit and check how the study outcomes and test direction were
coded. The AUC alone cannot establish fitness for any clinical role.

### Meta-Regression

OncoPath fits two separate models for the moderator, one for logit
sensitivity and one for logit specificity. Selecting a moderator leaves
the bivariate summary unchanged. A study missing its moderator can
contribute to pooling while being excluded from these models. Check the
counts and factor coding in the table notes before interpreting a
contrast. For example, if five of 20 studies lack imaging modality, the
regression can use 15 studies while pooling uses 20. Blank labels and
true missing values, including an explicit missing factor level made by
[`addNA()`](https://rdrr.io/r/base/factor.html), are excluded. A named
level such as `"Unknown"` enters the model as its own group. Use it only
if that comparison was intended.

## Running It From R

The call below uses the bundled `diagnosticmeta_test_categorical`
dataset, which contains the same 20 synthetic studies as the jamovi
workbook.

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`OncoPath`](https://www.serdarbalci.com/OncoPath/)`)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``diagnosticmeta_test_categorical``, package ``=`` ``"OncoPath"``)`\
`res`` ``<-`` `[`diagnosticmeta`](https://www.serdarbalci.com/OncoPath/reference/diagnosticmeta.md)`(`\
`  data            ``=`` ``diagnosticmeta_test_categorical``,`\
`  study           ``=`` ``"study"``,`\
`  true_positives  ``=`` ``"true_positives"``,`\
`  false_positives ``=`` ``"false_positives"``,`\
`  false_negatives ``=`` ``"false_negatives"``,`\
`  true_negatives  ``=`` ``"true_negatives"``,`\
`  covariate       ``=`` ``"imaging_modality"``,   ``# CT 5, MRI 9, ultrasound 6 studies`\
\
`  bivariate_analysis      ``=`` ``TRUE``,   ``# Reitsma bivariate random-effects model`\
`  hsroc_analysis          ``=`` ``TRUE``,   ``# Holling proportional-hazards SROC`\
`  heterogeneity_analysis  ``=`` ``TRUE``,   ``# Q, I-squared, tau-squared`\
`  meta_regression         ``=`` ``TRUE``,   ``` # needs `covariate` ``\
`  publication_bias        ``=`` ``TRUE``,   ``# Deeks' funnel plot asymmetry test`\
`  confidence_level        ``=`` ``95``,     ``# whole percentage from 50 to 99`\
`  zero_cell_correction    ``=`` ``"none"``, ``# none | constant | zero_cells | reciprocal_n`\
`  forest_plot             ``=`` ``TRUE``,`\
`  sroc_plot               ``=`` ``TRUE``,`\
`  funnel_plot             ``=`` ``TRUE``,`\
`  show_individual_studies ``=`` ``TRUE``,`\
`  show_interpretation     ``=`` ``TRUE`\
`)`

Match these arguments to the study design:

- Enter `confidence_level` as a whole percentage from 50 to 99.
- `zero_cell_correction = "none"` is the default. Model fitting adds 0.5
  to all four cells of each zero-cell study. The per-study table and
  plotted study points use raw counts.
- `"constant"` gives the same pooled fit as the default and applies the
  0.5 addition to the points shown in the forest and SROC plots.
  `"zero_cells"` adds 0.5 only to zero cells and can change the fit.
  `"reciprocal_n"` adds 1/N to all four cells of a zero-cell study,
  which can greatly reduce its weight. With positive denominators, zero
  true positives means 0% sensitivity and zero false negatives means
  100%. Down-weighting the affected estimates can move the pooled result
  in either direction. Compare estimates and intervals across fits.
- Deeks’ test starts from raw counts under every setting and applies its
  own correction.

### What Comes Back

    bivariateresults
                     parameter estimate ci_lower ci_upper p_value
            Pooled Sensitivity    81.67    76.63    85.83  <0.001
            Pooled Specificity    89.19    85.73    91.90  <0.001
     Positive Likelihood Ratio     7.56     5.60    10.21      NA
     Negative Likelihood Ratio     0.21     0.16     0.27      NA
         Diagnostic Odds Ratio    36.77    22.59    59.85      NA

    hsrocresults (proportional-hazards SROC, random-effects APMLE)
                                                   parameter estimate std_error z_value p_value
                       Diagnostic accuracy parameter (theta)   0.0897    0.0163  -56.00  <0.001
                              Between-study variance (tau^2)   0.0027    0.0018
     Area under the SROC curve (AUC = 1/(1 + theta))          0.918     0.014

    heterogeneity
         measure q_statistic df  p_value i_squared tau_squared
     Sensitivity       88.37 19   <0.001      79.1        0.36
     Specificity       95.33 19   <0.001      81.0        0.39

    publicationbias
                                  test statistic p_value interpretation
     Deeks' Funnel Plot Asymmetry Test    -0.49    0.63 No asymmetry detected (p >= 0.05)

The Wald test for theta compares the fitted curve with the chance
diagonal. A negative z points toward a curve above the diagonal under
the model assumptions. Clinical interpretation requires performance at
relevant thresholds.

Read these together rather than in isolation. Heterogeneity is
substantial (I-squared about 80% for both measures), and the analysis
warns that the 95% prediction interval for a new study is wide
(sensitivity 55%-94%, specificity 68%-97%). The pooled pair is therefore
an average over studies that differ more than sampling error explains;
the SROC curve and the prediction region describe this body of evidence
better than the pooled point. A non-significant Deeks’ test is not
evidence of absent publication bias.

### Meta-Regression

`meta_regression = TRUE` requires a `covariate` column naming a
study-level characteristic. With `imaging_modality` the model estimates
two contrasts (MRI and ultrasound against CT) for each of sensitivity
and specificity, on the logit scale.

\
`coef_table`` ``<-`` ``res``$``metaregression``$``asDF`\
[`names`](https://rdrr.io/r/base/names.html)`(``coef_table``)`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Measure"``, ``"Term"``, ``"Estimate"``, ``"SE"``, ``"Lower"``, ``"Upper"``, ``"t"``, ``"p"``)`\
`coef_table``$``p`` ``<-`` `[`format.pval`](https://rdrr.io/r/base/format.pval.html)`(``coef_table``$``p``, digits ``=`` ``3``, eps ``=`` ``0.001``)`\
`knitr``::`[`kable`](https://rdrr.io/pkg/knitr/man/kable.html)`(``coef_table``, digits ``=`` ``3``, row.names ``=`` ``FALSE``,`\
`             caption ``=`` ``"Separate logit models with 95% confidence intervals"``)`

| Measure | Term | Estimate | SE | Lower | Upper | t | p |
|:---|:---|---:|---:|---:|---:|---:|:---|
| Sensitivity | Intercept | 1.615 | 0.324 | 0.931 | 2.299 | 4.984 | \<0.001 |
| Sensitivity | imaging_modality MRI | -0.037 | 0.407 | -0.897 | 0.822 | -0.092 | 0.9279 |
| Sensitivity | imaging_modality Ultrasound | -0.318 | 0.445 | -1.258 | 0.622 | -0.714 | 0.4850 |
| Specificity | Intercept | 2.542 | 0.316 | 1.875 | 3.208 | 8.047 | \<0.001 |
| Specificity | imaging_modality MRI | -0.397 | 0.396 | -1.232 | 0.438 | -1.004 | 0.3295 |
| Specificity | imaging_modality Ultrasound | -0.842 | 0.417 | -1.721 | 0.037 | -2.021 | 0.0593 |

Separate logit models with 95% confidence intervals {.table
style="width:99%;"}

The random-effects regressions use modified Knapp–Hartung inference. The
column stored as `z_value` contains a **t** statistic here, with 17
residual degrees of freedom per model. For example, the specificity
contrast for ultrasound versus CT is about −0.842 (95% CI −1.721 to
0.037). Exponentiating gives an odds ratio of 0.43 for a negative test
among participants without the target condition. The interval includes
zero on the logit scale. There are only five CT studies, nine MRI
studies and six ultrasound studies. These exploratory contrasts cannot
establish whether the modalities are equivalent or which performs best.

### Presentation Options

`forest_plot`, `sroc_plot` and `funnel_plot` control the three figures
(the funnel plot also requires `publication_bias = TRUE`);
`color_palette` sets their color scheme and `show_plot_explanations`
adds a note under each explaining how to read it.
`show_individual_studies` adds the per-study sensitivity and specificity
table, which is worth keeping — a pooled estimate without the studies
behind it is hard to sanity-check.

## Using the Analysis in jamovi

Open **☰ → Open → Data Library → OncoPath → Diagnostic Test
Meta-Analysis**. The two saved analyses use the same 20 synthetic
studies. Select a results table to see the analysis settings. Use **Save
As** to keep a copy for the exercises.

1.  In the REML analysis, enable **Individual study results** and check
    Study_1. The 81 true positives and 30 false negatives give 81/111 =
    73.0% sensitivity. The 153 true negatives and 10 false positives
    give 153/163 = 93.9% specificity.
2.  In **Reporting Options**, enable **Clinical interpretation**. With
    the REML estimates held fixed, PPV is 28.5% at 5% prevalence and
    65.4% at 20% prevalence. These are hypothetical settings. The study
    counts do not supply a prevalence estimate for your laboratory.
3.  In **Analysis Options**, toggle **Meta-regression (covariate
    effects)**. Check which table changes and which pooled estimates
    stay fixed.

| Saved configuration | What to compare |
|----|----|
| REML with imaging modality | The pooled sensitivity and specificity, forest and SROC plots, and exploratory MRI and ultrasound contrasts against CT. Deeks’ test addresses small-study effects. |
| Fixed effects with 90% intervals | The common-effect estimates and their uncertainty. On these data, sensitivity is 78.1% (90% CI 76.1%–80.0%) and specificity is 86.3% (84.9%–87.5%). The model estimates no between-study variance, so the SROC plot can show the pooled point and its confidence region while the random-effects curve and prediction region are unavailable. |

The fixed-effect analysis illustrates the common-effect assumption and a
different interval level. To isolate the effect of each setting, first
change **Confidence level** alone, then change **Estimation method**
alone. For zero-cell sensitivity analysis use a copy with zero counts
and compare the default with **+0.5 to the zero cells only**.

### Step-by-Step Instructions

1.  **Import Data**: Load your diagnostic test dataset into jamovi

2.  **Access Function**:

    - Navigate to **Analyses → OncoPath → Meta-Analysis → Diagnostic
      Test Meta-Analysis for Pathology**

3.  **Variable Assignment**:

    - **Study Identifier (required)**: Select study name/ID variable
    - **True Positives (disease+, test+)**: Select TP column
    - **False Positives (disease-, test+)**: Select FP column
    - **False Negatives (disease+, test-)**: Select FN column
    - **True Negatives (disease-, test-)**: Select TN column
    - **Meta-Regression Covariate (optional)**: Variable for
      meta-regression

4.  **Analysis Options**:

    - ✅ **Bivariate random-effects model** (enabled by default)
    - **Proportional-hazards SROC analysis**: Separate random-effects
      APMLE summary ROC model (Holling)
    - **Heterogeneity assessment (study variability)**: Q statistic,
      I-squared, and tau-squared
    - **Meta-regression (covariate effects)**: Enable for covariate
      investigation
    - **Publication bias assessment (Deeks’ test)**: Deeks’ test of
      funnel-plot asymmetry
    - **Individual study results**: Per-study sensitivity, specificity,
      and Wilson intervals

5.  **Visualization Options**:

    - **Forest plot (sensitivity & specificity)**: Study-specific
      sensitivity/specificity
    - **Summary ROC plot**: Observed sensitivity and false-positive rate
      pairs, with bivariate summary overlays when estimable
    - **Funnel plot (publication bias)**: Deeks’ small-study-effects
      plot, enabled with the corresponding test

## Interpreting Results

### Primary Outcomes

#### Pooled Sensitivity and Specificity

\
`# Pooled estimates for diagnostic_data above (bivariate model, REML)`\
`# Pooled Sensitivity: 85.8% (95% CI: 78.0%-91.1%)`\
`# Pooled Specificity: 80.8% (95% CI: 74.7%-85.8%)`

**Interpretation**: - **Sensitivity (85.8%)**: Test correctly identifies
about 86 of every 100 diseased cases - **Specificity (80.8%)**: Test
correctly identifies about 81 of every 100 non-diseased cases -
**Confidence Intervals**: Range of plausible values for true parameters

#### Diagnostic Accuracy Measures

\
`# Example calculations for interpretation`\
`pooled_sens`` ``<-`` ``0.858`\
`pooled_spec`` ``<-`` ``0.808`\
\
`# Likelihood ratios`\
`positive_lr`` ``<-`` ``pooled_sens`` ``/`` ``(``1`` ``-`` ``pooled_spec``)`\
`negative_lr`` ``<-`` ``(``1`` ``-`` ``pooled_sens``)`` ``/`` ``pooled_spec`\
`diagnostic_or`` ``<-`` ``positive_lr`` ``/`` ``negative_lr`\
\
`# Create interpretation table`\
`measures`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  Measure ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Positive Likelihood Ratio"``, ``"Negative Likelihood Ratio"``,`\
`              ``"Diagnostic Odds Ratio"``)``,`\
`  Value ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(`[`round`](https://rdrr.io/r/base/Round.html)`(``positive_lr``, ``2``)``, `[`round`](https://rdrr.io/r/base/Round.html)`(``negative_lr``, ``2``)``, `\
`            `[`round`](https://rdrr.io/r/base/Round.html)`(``diagnostic_or``, ``1``)``)``,`\
`  Interpretation ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`    ``"Multiply pre-test odds by this value after a positive result"``,`\
`    ``"Multiply pre-test odds by this value after a negative result"``,`\
`    ``"Compare the odds of a positive result between disease groups"`\
`  ``)`\
`)`\
\
`knitr``::`[`kable`](https://rdrr.io/pkg/knitr/man/kable.html)`(``measures``, caption ``=`` ``"Diagnostic Accuracy Interpretation"``)`

| Measure | Value | Interpretation |
|:---|---:|:---|
| Positive Likelihood Ratio | 4.47 | Multiply pre-test odds by this value after a positive result |
| Negative Likelihood Ratio | 0.18 | Multiply pre-test odds by this value after a negative result |
| Diagnostic Odds Ratio | 25.40 | Compare the odds of a positive result between disease groups |

Diagnostic Accuracy Interpretation {.table}

A likelihood ratio below 1 lowers the odds of disease, a ratio above 1
raises them, and a ratio of 1 leaves them unchanged. The resulting
probability also depends on the pre-test probability. The false-positive
rate is the share of people without disease who test positive. The
false-positive share among all positive results is 1 − PPV and depends
on sensitivity, specificity and prevalence. The DOR can be identical for
different sensitivity and specificity pairs. [Glas et al.,
2003](https://doi.org/10.1016/S0895-4356(03)00177-X).

### Heterogeneity Assessment

The analysis reports I² separately for sensitivity and specificity. Each
value describes a univariate logit model. Conventional percentage bands
can obscure how much accuracy actually varies across settings,
especially with few studies. Compare study points, thresholds,
prediction intervals and the joint SROC prediction region. A high I²
alone cannot identify a threshold effect. [Cochrane guidance on planning
a diagnostic accuracy
synthesis](https://www.cochrane.org/sites/default/files/learning_modules/DTA_modules/7.4%20Planning%20analyses%20Corrected/story.html)

**Clinical Sources of Heterogeneity**: - Patient population differences
(disease stage, demographics) - Technical variations (antibody sources,
protocols) - Methodological differences (blinding, reference
standards) - Geographic or temporal factors

### Publication Bias

**Deeks’ Funnel Plot Test** uses effective-sample-size-weighted
regression of log DOR on inverse square root of effective sample size.
The module shows the statistic and p-value as descriptive only with
fewer than 10 studies or when more than a quarter of studies have a zero
cell.

- **p \< 0.05 with adequate data**: Evidence of funnel asymmetry.
  Publication bias, heterogeneity, differing test thresholds and genuine
  variation with study size are possible explanations.
- **p ≥ 0.05 with adequate data**: Asymmetry was not detected. The test
  has low power when DORs vary across studies, and a result like this
  cannot rule out publication bias.

## Clinical Applications

### IHC Marker Validation

When validating immunohistochemistry markers:

\
`# Clinical decision framework`\
`create_clinical_table`` ``<-`` ``function``(``sens``, ``spec``)`` ``{`\
`  ``# Calculate predictive values at different prevalences`\
`  ``prevalences`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.05``, ``0.10``, ``0.20``, ``0.50``)`\
`  `\
`  ``ppv`` ``<-`` `[`sapply`](https://rdrr.io/r/base/lapply.html)`(``prevalences``, ``function``(``prev``)`` ``{`\
`    ``(``sens`` ``*`` ``prev``)`` ``/`` ``(``sens`` ``*`` ``prev`` ``+`` ``(``1``-``spec``)`` ``*`` ``(``1``-``prev``)``)`\
`  ``}``)`\
`  `\
`  ``npv`` ``<-`` `[`sapply`](https://rdrr.io/r/base/lapply.html)`(``prevalences``, ``function``(``prev``)`` ``{`\
`    ``(``spec`` ``*`` ``(``1``-``prev``)``)`` ``/`` ``(``(``1``-``sens``)`` ``*`` ``prev`` ``+`` ``spec`` ``*`` ``(``1``-``prev``)``)`\
`  ``}``)`\
`  `\
`  `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`    Prevalence ``=`` `[`paste0`](https://rdrr.io/r/base/paste.html)`(``prevalences`` ``*`` ``100``, ``"%"``)``,`\
`    PPV ``=`` `[`paste0`](https://rdrr.io/r/base/paste.html)`(`[`round`](https://rdrr.io/r/base/Round.html)`(``ppv`` ``*`` ``100``, ``1``)``, ``"%"``)``,`\
`    NPV ``=`` `[`paste0`](https://rdrr.io/r/base/paste.html)`(`[`round`](https://rdrr.io/r/base/Round.html)`(``npv`` ``*`` ``100``, ``1``)``, ``"%"``)`\
`  ``)`\
`}`\
\
`# Example with pooled estimates`\
`clinical_table`` ``<-`` ``create_clinical_table``(``0.858``, ``0.808``)`\
`knitr``::`[`kable`](https://rdrr.io/pkg/knitr/man/kable.html)`(``clinical_table``, `\
`             caption ``=`` ``"Predictive Values at Different Disease Prevalences"``)`

| Prevalence | PPV   | NPV   |
|:-----------|:------|:------|
| 5%         | 19%   | 99.1% |
| 10%        | 33.2% | 98.1% |
| 20%        | 52.8% | 95.8% |
| 50%        | 81.7% | 85.1% |

Predictive Values at Different Disease Prevalences {.table}

**Key Clinical Insights**: - **Sensitivity (86%) and specificity (81%)**
describe the test, not its fitness for a role. Whether it suits
screening or confirmation depends on the prevalence in the population
you test and on what a missed case or a false positive costs -
**Prevalence Dependency**: Predictive values vary markedly with disease
prevalence - **Heterogeneity**: with a wide prediction interval,
predictive values in your own setting can differ markedly from the table
above

### AI Algorithm Meta-Analysis

Special considerations for AI/ML algorithms:

1.  **Dataset Diversity**: Compare study populations, settings and
    reference standards
2.  **Technical Specifications**: Algorithm versions, preprocessing
3.  **Validation Approach**: Cross-validation vs. external validation
4.  **Performance Variation**: Prediction intervals show the range
    compatible with model assumptions for comparable future studies

## Advanced Interpretation

### Meta-Regression Results

When investigating covariates:

\
`# Example meta-regression results`\
`# Sensitivity ~ Patient Population`\
`# Advanced vs. Mixed: β = -0.45, p = 0.02`\
`# Interpretation: β is a difference in logit sensitivity, so the odds of a`\
`# positive result in diseased patients are exp(-0.45) = 0.64 times those in`\
`# the mixed population - about 36% lower ODDS, not 45% lower sensitivity`

Describe covariate estimates as exploratory study-level associations.
Consider the uncertainty, the number of comparisons, and study features
that may be confounded with the covariate.

### Checking contrasts and the funnel plot

For a categorical moderator, identify the fitted reference level before
interpreting a coefficient. With custom treatment coding in R, check the
contrast matrix against the displayed group labels. A positive logit
coefficient means higher odds for the modeled outcome relative to that
reference. A study without a moderator value can contribute to pooling
while being excluded from the regression.

The [Deeks regression](https://pubmed.ncbi.nlm.nih.gov/16085191/) needs
residual variation to estimate the slope’s standard error. Ten distinct
study identifiers with only two distinct combinations of effective
sample size and log diagnostic odds ratio can give a perfect line. In
that case the p-value is unavailable. Check independence and the
original counts before interpreting the funnel.

### Quality Assessment

Use **QUADAS-3** to assess risk of bias and applicability for each
selected accuracy estimate. Its domains address participants, index
test, target condition and analysis. [QUADAS-3 tool and
guidance](https://www.bristol.ac.uk/population-health-sciences/projects/quadas/quadas-3/quadas-3-tool/).

## Troubleshooting Common Issues

### Data Problems

For zero cells, verify the source counts first. The default model uses a
continuity correction for fitting. Compare the raw study estimates with
the pooled estimates and assess sensitivity to the correction. If errors
are rare, compare with a binomial bivariate model. Use prespecified
study eligibility criteria when deciding which studies to include.

### Interpretation Challenges

**High heterogeneity** warrants checking positivity thresholds, disease
spectrum and reference standards. Interpret per-margin I² alongside the
prediction intervals and SROC plot. Subgroup analysis and
meta-regression require enough independent studies and should follow a
prespecified rationale.

**Funnel Asymmetry Detected**: - **Implication**: Small and large
studies report different accuracy; if publication bias is the cause, the
pooled results may be overestimated - **Action**: Look for a clinical
explanation first, then search for unpublished studies

## Sample Results Interpretation

### The ten-study example

This summary uses the synthetic `diagnostic_data` created at the start
of the article. The Data Library example uses a different set of 20
studies.

\
`# Sample results summary`\
`results_summary`` ``<-`` ``"`\
`Bivariate Meta-Analysis Results (n=10 studies, N=7,314 participants):`\
`- Pooled Sensitivity: 85.8% (95% CI: 78.0%-91.1%)`\
`- Pooled Specificity: 80.8% (95% CI: 74.7%-85.8%)`\
`- Positive Likelihood Ratio: 4.48 (3.56-5.63)`\
`- Negative Likelihood Ratio: 0.18 (0.12-0.26)`\
`- Diagnostic Odds Ratio: 25.5 (18.9-34.3)`\
`- 95% prediction interval for a new study: sensitivity 47.2%-97.6%,`\
`  specificity 51.9%-94.3%`\
\
`Heterogeneity Assessment (univariate, per margin):`\
`- Sensitivity I²: 78.8%`\
`- Specificity I²: 96.7%`\
\
`Publication Bias:`\
`- Deeks' test: t = 1.71, p = 0.13 (no asymmetry detected; 10 studies give`\
`  the test little power)`\
`"`\
\
[`cat`](https://rdrr.io/r/base/cat.html)`(``results_summary``)`\
`#> `\
`#> Bivariate Meta-Analysis Results (n=10 studies, N=7,314 participants):`\
`#> - Pooled Sensitivity: 85.8% (95% CI: 78.0%-91.1%)`\
`#> - Pooled Specificity: 80.8% (95% CI: 74.7%-85.8%)`\
`#> - Positive Likelihood Ratio: 4.48 (3.56-5.63)`\
`#> - Negative Likelihood Ratio: 0.18 (0.12-0.26)`\
`#> - Diagnostic Odds Ratio: 25.5 (18.9-34.3)`\
`#> - 95% prediction interval for a new study: sensitivity 47.2%-97.6%,`\
`#>   specificity 51.9%-94.3%`\
`#> `\
`#> Heterogeneity Assessment (univariate, per margin):`\
`#> - Sensitivity I²: 78.8%`\
`#> - Specificity I²: 96.7%`\
`#> `\
`#> Publication Bias:`\
`#> - Deeks' test: t = 1.71, p = 0.13 (no asymmetry detected; 10 studies give`\
`#>   the test little power)`

### Clinical Translation

> The ten synthetic studies yielded summary sensitivity of 85.8% and
> specificity of 80.8%. At a pre-test probability of 10%, the likelihood
> ratios translate to about 33% probability of disease after a positive
> result and 1.9% after a negative result. These calculations assume the
> operating point applies in that setting. The broad prediction
> intervals make that assumption uncertain. Deeks’ test had little power
> to detect asymmetry.

Before using the result in another setting, compare patient spectrum,
staining protocol and thresholds. The clinical consequences of false
positives and false negatives determine how much uncertainty is
acceptable.

## Best Practices

### Planning Your Meta-Analysis

1.  **Define Research Question**:
    - **Population**: Target patient population
    - **Index Test**: Diagnostic test of interest
    - **Reference Standard**: Gold standard comparator
    - **Outcomes**: Sensitivity, specificity, likelihood ratios
2.  **Literature Search Strategy**:
    - Multiple databases (PubMed, Embase, Cochrane)
    - Comprehensive search terms and filters
    - Reference screening and author contact
3.  **Data Extraction**:
    - Standardized forms and double extraction
    - 2×2 table reconstruction when needed

### Reporting Standards

Follow **PRISMA-DTA** guidelines: - ✅ Structured abstract with key
results - ✅ Study selection flow diagram\
\- ✅ Included studies characteristics table - ✅ Forest plots for
sensitivity and specificity - ✅ Summary ROC plot with confidence
region - ✅ Heterogeneity assessment and exploration - ✅ Publication
bias assessment - ✅ Clinical implications discussion

## Conclusion

Diagnostic test meta-analysis summarizes evidence about accuracy in the
included settings. Its usefulness for a new setting depends on study
quality, comparability and applicability.

1.  **Use bivariate models** for sensitivity and specificity analysis
2.  **Investigate heterogeneity** through meta-regression and subgroups
3.  **Assess funnel-plot asymmetry** with Deeks’ test, recognizing that
    asymmetry can reflect heterogeneity or threshold effects and
    non-significance does not rule out publication bias
4.  **Consider clinical context** when interpreting pooled results
5.  **Follow reporting guidelines** for transparent communication

Use QUADAS-3 to assess risk of bias and applicability, and report the
review following PRISMA-DTA.

## References

1.  Reitsma JB, et al. Bivariate analysis of sensitivity and specificity
    produces informative summary measures in diagnostic reviews. *J Clin
    Epidemiol*. 2005;58(10):982-990.

2.  Holling H, Böhning W, Böhning D. Meta-analysis of diagnostic studies
    based upon SROC-curves: a mixed model approach using the Lehmann
    family. *Statistical Modelling*. 2012;12(4):347–375.
    [Article](https://doi.org/10.1177/1471082X1201200403).

3.  Rutter CM, Gatsonis CA. A hierarchical regression approach to
    meta-analysis of diagnostic test accuracy evaluations. *Stat Med*.
    2001;20(19):2865-2884.

4.  Deeks JJ, et al. The performance of tests of publication bias and
    other sample size effects in systematic reviews of diagnostic test
    accuracy. *J Clin Epidemiol*. 2005;58(9):882-893.

5.  Whiting PF, Tomlinson E, Rutjes AWS, et al. QUADAS-3: a revised tool
    for the quality assessment of diagnostic test accuracy studies. *Ann
    Intern Med*. 2026;179(4).
    [Article](https://doi.org/10.7326/ANNALS-25-02104).

6.  McInnes MDF, et al. Preferred Reporting Items for Systematic Review
    and Meta-analysis of Diagnostic Test Accuracy Studies: PRISMA-DTA
    Statement. *JAMA*. 2018;319(4):388-396.
