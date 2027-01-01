# OncoPath examples in jamovi

Open **☰ → Open → Data Library → OncoPath** and choose a workbook below.
All seven use synthetic data. Click a result to inspect its settings.
Use **Save As** before trying an exercise, then change one option at a
time.

## [Swimmer Plot Analysis](https://github.com/sbalci/OncoPath/raw/master/data/swimmerplot_sample.omv)

1.  Follow the four milestones in the first analysis. The median
    observed duration is **19.5 months** across 20 patients.
2.  The second analysis uses `FollowUpStatus` for reverse Kaplan–Meier
    follow-up. **Yes** means an event and **No** means right censoring.
    Hide the markers drawn from `EventType` and `EventTime`. The
    follow-up estimate should remain **23 months**. Both analyses count
    11/20 responders (55%).
3.  In a copy, clear the response of a patient with stable disease. ORR
    remains 11/20. The response-evaluable subset now has 19 patients.
    Check the notice for its ORR.

## [Waterfall Plot](https://github.com/sbalci/OncoPath/raw/master/data/waterfall_percentage_basic.omv)

Each patient contributes one signed percentage. Color identifies
`Treatment`. Find PT07 at −30% (partial response) and PT17 at +20%
(progressive disease). Turn off **Response category above each bar**.
The objective response count stays at 7/20 (35%). Adding nine stable
cases gives disease control of 16/20 (80%). A single change per patient
cannot establish a confirmed RECIST response.

## [Waterfall and Spider Plot](https://github.com/sbalci/OncoPath/raw/master/data/waterfall_raw_longitudinal.omv)

Trace PT15 from 52 mm at baseline to 31.2 mm at month 2 (−40%) and 62.4
mm at month 6. The patient progresses relative to the smallest
measurement but still counts among the 12/15 responders. Toggle **Median
response** to locate the median best change (−67.1%). In the duration
table, only one responder progressed, and the Kaplan–Meier median was
not reached during follow-up. These measurements omit deaths and new
lesions. The similarly named R dataset has different measurements and
gives 11/15 responders. Use the workbook throughout this exercise.

Toggle **Time-to-response & duration of response (KM)**. Compare the
responder count with the number whose onset can be dated. A supplied
category alone gives no onset date. Unknown time in response cannot be
counted as zero.

## [Diagnostic Test Meta-Analysis](https://github.com/sbalci/OncoPath/raw/master/data/diagnosticmeta_test_categorical.omv)

1.  Check Study_1 against the forest plot. Sensitivity is 81/111 (73.0%)
    and specificity is 153/163 (93.9%). Across 20 studies, bivariate
    REML gives pooled sensitivity of 81.7%. Compare its confidence
    limits with the wider 95% prediction interval for a new study
    (54.7–94.3%). Treat `imaging_modality` as exploratory.
2.  In the fixed-effects analysis, raise **Confidence level** from 90%
    to 95%. The confidence interval widens while pooled sensitivity
    stays at 78.1%.
3.  Clear one `imaging_modality` value in a copy. In the first analysis,
    check that the regression uses 19 studies while the pooled analysis
    still uses 20.

## [IHC Heterogeneity](https://github.com/sbalci/OncoPath/raw/master/data/ihcheterogeneity_test.omv)

Two missing `biopsy4` scores leave 48 of 50 cases for the four-biopsy
mean. With `wholesection` as the reference, change **Systematic
difference margin (%)** from 5 to 10. Biopsy 1 now falls within the
margin, with unchanged mean bias. Prespecify this margin in real
studies.

Without a reference, inspect the six pairs. Biopsy 2 minus biopsy 1
averages +0.08 percentage points, yet the limits of agreement span
−31.73 to +31.90 points. Check **Copy-ready report sentences** against
the comparison rows and their sample sizes. If a pair has fewer than
three joint observations, look for the reason it was skipped.

In the first analysis compare **Cases** with **Cases With Defined CV**.
An undefined coefficient of variation (CV) leaves the case in the total
but excludes it from the compartment CV. Select **Reproducibility & bias
assessment**, enable **Clinical interpretation** and **Clinical
recommendations**, then toggle **Variance component analysis**. The
variance paragraph should appear and disappear with that option.

## [Pathology Interrater Style Clustering](https://github.com/sbalci/OncoPath/raw/master/data/pathagreement_clustering.omv)

A majority agrees on 79/80 cases. All 12 readers agree on just 11/80.
Compare Gwet’s AC1 and PABAK with Fleiss’ kappa. The style groups are
exploratory. In **Rater disagreement with consensus**, find a category a
reader uses more or less often than peers. This comparison alone cannot
determine which reader is correct.

In **Style Group Agreement with Reference Standard**, compare the three
kappa estimates with their conditional intervals. The 1,000 bootstrap
draws resample cases while keeping the observed readers and their group
assignments fixed.

For readers A and B, check the order **Benign → EIN → Adenocarcinoma**.
The nine cells in **Cross-tabulation Matrix** account for all 80 cases.
Switch quadratic weights to **Unweighted**. Kappa falls from 0.802 to
0.656 because adjacent disagreements now carry the full penalty.

## [IHC Reader Reproducibility (Clinical Cutoff)](https://github.com/sbalci/OncoPath/raw/master/data/ihc_reader_reproducibility.omv)

The 180 specimens come from 90 patients. In each analysis, 500 bootstrap
draws resample whole patients and keep the readers fixed. Open each
analysis to inspect its settings. To see the corresponding R command,
turn on **Syntax mode** in jamovi.

- **Numeric** uses scores ≥50 as positive. Under **Both populations**,
  compare 174 available specimens for reader 1 with 162 shared by all
  three readers. Scores 1 and 2 have 55 pairs with either score in 45–55
  inclusive. Narrow the width from 5 to 2 and recount.
- **Ordinal** starts positive calls at Moderate. Check which pairs
  include Weak or Moderate, the two grades nearest the cutoff.
- **Binary** includes two recorded Indeterminate calls and five blanks
  for reader 1. Compare the determinate and all-observed tables. Blanks
  remain missing in both. All 180 specimens have a reference
  classification, so the **Unavailable Reference Classifications** table
  stays hidden. Turn off **Reader accuracy against reference**. The
  availability table now shows **Reference not assessed**. Restore the
  option to recover the reference groups.
