# Pathology Interrater Reliability: Categorical Agreement, Style Clustering, and Clinical-Cutoff Workflows

## What `pathagreement` Is For

Reproducibility between pathologists is central to grading, biomarker
scoring, and diagnostic classification. In jamovi the analysis is under
**OncoPath -\> Agreement -\> Pathology Interrater Reliability**; in R it
is
[`pathagreement()`](https://www.serdarbalci.com/OncoPath/reference/pathagreement.md).

`pathagreement` supports two complementary study designs:

1.  **Standard categorical and ordinal interrater agreement**
    (`readerWorkflow = "off"`, the default): Cohen’s kappa (unweighted,
    linear, or quadratic weighted), Fleiss’ kappa and Conger’s kappa for
    three or more raters, Krippendorff’s alpha (allowing partial
    ratings), Gwet’s AC1/AC2, PABAK, consensus scoring,
    category-specific agreement, and hierarchical diagnostic style
    clustering (Usubutun et al., 2012).
2.  **Independent-reader clinical-cutoff workflows** (`readerWorkflow`
    set to `"binary"`, `"ordinal_cutoff"`, or `"numeric_cutoff"`):
    evaluates each reader against a reference standard (disease standard
    or consensus/method comparator), quantifies pairwise disagreement
    overall and within a prespecified near-cutoff band, tracks missing
    and nondiagnostic/indeterminate calls explicitly, supports
    paired-modality long-format studies, and estimates patient-cluster
    bootstrap intervals when multiple specimens come from the same
    patient.

For continuous measurements from different regions of the same tumor,
such as whole-section and core-biopsy Ki-67 percentages, use **IHC
Heterogeneity Analysis** (`ihcheterogeneity`).

Open **Pathology Interrater Style Clustering** in jamovi’s **Open → Data
Library → OncoPath** to compare standard multi-reader agreement and a
two-reader quadratic-weighted kappa. **IHC Reader Reproducibility
(Clinical Cutoff)** includes numeric, ordinal and binary workflows with
annotated settings. Each workbook uses synthetic cases.

## Standard Multi-Rater Agreement and Diagnostic Style Clustering

The bundled `pathagreement_clustering` dataset contains 80 synthetic
endometrial pathology cases classified by 12 pathologists (`A` through
`L`) and an expert `Reference` on a three-level ordered scale
(`Benign < EIN < Adenocarcinoma`).

In **Multi-reader agreement, consensus and style**, check that
**Categorical Reader Variables** contains A through L. Keep `Reference`
separate and choose **Expert consensus comparator** under **Reference
Interpretation and Reader Study Design**. Each column should represent a
different reader. Confirm the order of the grades and check the labels
for differences in capitalization and spaces. For example, `EIN` and
`ein` count as separate categories.

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`OncoPath`](https://www.serdarbalci.com/OncoPath/)`)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``pathagreement_clustering``, package ``=`` ``"OncoPath"``)`\
[`head`](https://rdrr.io/r/utils/head.html)`(``pathagreement_clustering``[``, ``1``:``8``]``, ``4``)`\
`#>   Case_ID      Reference              A              B              C              D              E              F`\
`#> 1 EIN_001 Adenocarcinoma Adenocarcinoma            EIN            EIN            EIN Adenocarcinoma Adenocarcinoma`\
`#> 2 EIN_002            EIN            EIN            EIN            EIN            EIN            EIN            EIN`\
`#> 3 EIN_003 Adenocarcinoma Adenocarcinoma Adenocarcinoma Adenocarcinoma Adenocarcinoma Adenocarcinoma Adenocarcinoma`\
`#> 4 EIN_004 Adenocarcinoma            EIN Adenocarcinoma Adenocarcinoma Adenocarcinoma Adenocarcinoma Adenocarcinoma`

### Multi-Rater Coefficients, Consensus, and Style Groups

\
`res_multi`` ``<-`` `[`pathagreement`](https://www.serdarbalci.com/OncoPath/reference/pathagreement.md)`(`\
`  data              ``=`` ``pathagreement_clustering``,`\
`  vars              ``=`` ``LETTERS``[``1``:``12``]``,`\
`  caseID            ``=`` ``"Case_ID"``,`\
`  referenceStandard ``=`` ``"Reference"``,`\
`  referenceType     ``=`` ``"consensus"``,`\
`  fleissCI          ``=`` ``TRUE``,`\
`  kripp             ``=`` ``TRUE``,`\
`  krippMethod       ``=`` ``"nominal"``,`\
`  gwetAC            ``=`` ``TRUE``,`\
`  pabak             ``=`` ``TRUE``,`\
`  consensus         ``=`` ``TRUE``,`\
`  consensus_method  ``=`` ``"majority"``,`\
`  performClustering ``=`` ``TRUE``,`\
`  nStyleGroups      ``=`` ``3`\
`)`

The example illustrates why the definition of agreement matters.

- **Complete unanimous agreement** across all 12 pathologists occurs on
  `13.8%` (11/80) of cases, yet **majority consensus** (\>50% agreement)
  is reached on `79/80` (`98.8%`) of cases (`11` unanimous, `63`
  super-majority `>=2/3`, `5` simple majority, `1` no consensus).
- **Nominal (unweighted) coefficients** treat a one-step disagreement
  (`Benign` vs. `EIN`) the same as a two-step disagreement (`Benign`
  vs. `Adenocarcinoma`):
  - **Fleiss’ kappa**: `0.549` (SE `0.032`, 95% CI `0.485` to `0.614`,
    Moderate).
  - **Gwet’s AC1**: `0.573` (95% CI `0.514` to `0.632`, Moderate).
  - **PABAK**: `0.565` (pairwise observed agreement `Po = 0.710`). With
    three categories the calculation uses the Brennan–Prediger chance
    agreement of 1/3.
  - **Krippendorff’s alpha (nominal)**: `0.550`.
- **Ordinal coefficients** give partial credit for adjacent-grade
  disagreements. Gwet’s AC2 and weighted Cohen’s kappa preserve the full
  declared category order (including any unused intermediate level);
  Krippendorff’s ordinal alpha weights ranks by observed marginal
  counts, so an unused intermediate level has no effect on it:
  - **Krippendorff’s alpha (ordinal)**: `0.683`. To reproduce this
    value, open **Advanced: Statistical Methods** and change **Data
    measurement level** to **Ordinal** (`krippMethod = "ordinal"`). The
    same readers now receive partial credit for adjacent grades.
  - **Gwet’s AC2 (ordinal weights)**: `0.704` (95% CI `0.652` to
    `0.755`, Substantial).
- **Diagnostic style clustering** (`performClustering = TRUE`, Ward
  linkage, 3 groups) separates three rater clusters with distinct
  diagnostic patterns:
  - `Style 1`: `A, B, C, D, E, F, G, H` (8 raters, mean within-group
    agreement `77.7%`).
  - `Style 2`: `I, J` (2 raters, `73.8%`).
  - `Style 3`: `K, L` (2 raters, `70.0%`).

For **Discordant case threshold**, compare every reader in one style
group with every reader in another. Count the discordant pairs and
divide by the number of cross-group pairs. The score is the largest such
proportion across group pairs. If two readers in one group both choose
EIN and a reader in the other group chooses Benign, both cross-group
pairs disagree. The score is 1, even though two readers agree with the
majority.

The style groups describe rating patterns in this sample. They do not
establish which group makes better diagnoses. Under **Advanced:
Consensus Analysis**, switch **Consensus threshold** from majority to
unanimous. The number of cases meeting the threshold drops from 79 to
11. With 12 readers, a majority needs 7 votes and a super majority needs
8. The summary counts unanimous cases separately. If you use the most
frequent category overall to resolve a 6–6 split, it must be unique and
one of the tied choices. Resolved ties remain separate from cases that
met the voting threshold.

**Rater disagreement with consensus** (`raterBiasAnalysis = TRUE`)
compares each reader with the other readers. A difference in category
use can reflect the case mix or the peers’ decisions. Even a reader who
matches a reference on all ten cases can disagree with two peers who
both differ from that reference on four cases. Use the reference table
for the separate comparison with the reference. See the [FDA guidance on
reporting diagnostic
agreement](https://www.fda.gov/regulatory-information/search-fda-guidance-documents/statistical-guidance-reporting-results-studies-evaluating-diagnostic-tests-guidance-industry-and-fda).

Read case and category counts alongside the selected coefficient. A
complete panel can omit a category that occurs exclusively in partial
panels. Pairwise Cohen comparisons can use different cases. If the
requested coefficient cannot be estimated, check the primary method and
the warning before quoting a fallback estimate.

### Pairwise Weighted Kappa for Ordered Scales

For two raters scoring an ordered scale, set `wght = "equal"` (linear)
or `wght = "squared"` (quadratic). Weighted kappa uses the full declared
factor levels so an unobserved intermediate grade (for example `1+`
absent in a `0 < 1+ < 2+ < 3+` HER2 scale) still contributes the correct
distance between `0` and `2+`.

\
`res_pair`` ``<-`` `[`pathagreement`](https://www.serdarbalci.com/OncoPath/reference/pathagreement.md)`(`\
`  data ``=`` ``pathagreement_clustering``,`\
`  vars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"A"``, ``"B"``)``,`\
`  wght ``=`` ``"squared"``,`\
`  sft  ``=`` ``TRUE`\
`)`\
`res_pair``$``kappaTable``$``asDF`\
`#>                                     method     kappa         se  ci_lower  ci_upper       z            p interpretation`\
`#> "cohens" Weighted Kappa (quadratic weights) 0.8019189 0.04996694 0.7039855 0.8998523 7.17478 7.242333e-13 Almost Perfect`

Readers A and B agree exactly in 64 of 80 cases. In **Step 1: Core
Agreement Analysis**, change **Weighting scheme** from **Squared** to
**Unweighted**. Kappa falls from 0.802 to 0.656 while the count of exact
matches stays at 64. Squared weights give 0.75 credit to an
adjacent-grade disagreement on this three-level scale, while unweighted
kappa gives it zero.

The method label and a table note name the weights actually applied. If
a rater never used a category (one column holds only the levels that
occur in it, as jamovi columns do), ordered columns are placed on one
shared scale so the weighted statistic is still computed; a message
names the categories each rater did not use.

For three or more raters, check `exct = TRUE` to report Conger’s (1980)
kappa (which uses rater-specific marginals rather than pooled
marginals). Note that Conger’s kappa is a distinct estimator, not a more
precise version of Fleiss’ kappa, and its confidence intervals use the
rater-specific asymptotic standard error (`irrCAC`).

## Independent-Reader Clinical-Cutoff Workflows

Many biomarker validation studies ask two sharper clinical questions
than an overall kappa:

1.  **How accurately does each reader call cases above vs. below a
    treatment cutoff?**
2.  **How much do readers disagree overall vs. specifically near the
    clinical cutoff?**

The bundled `ihc_reader_reproducibility` dataset has 180 synthetic
specimens from 90 patients (`patient_id`, two specimens per patient)
scored by three fictional readers as numeric percentages
(`score1..score3`), four-level ordered grades (`grade1..grade3`), and
binary calls with `Indeterminate` entries (`call1..call3`), alongside a
binary `reference` (`Absent`/`Present`).

Start with **Numeric cutoff and patient-cluster intervals**. The study
uses `case_id` for a specimen and `patient_id` for the patient who
supplied it. Keep these assignments separate. Under **Reader Accuracy
and Cutoff Agreement**, choose **At or above cutoff** and set the cutoff
to 50 and the width to 5. A score of exactly 50 counts as positive. The
cutoff, band and disease reference are assumptions of this simulation.

When the wide data include reader characteristics, select `case_id`
before turning on **Metadata rows in the dataset**. For example, a row
labeled `META_experience` with 31 and 65 years would otherwise resemble
two scores on opposite sides of the cutoff. The analysis waits for the
ID before computing agreement. With reference accuracy off, the
availability table labels the reference as unassessed. Turning it back
on restores the reference groups.

\
[`data`](https://rdrr.io/r/utils/data.html)`(``ihc_reader_reproducibility``, package ``=`` ``"OncoPath"``)`\
\
`res_cutoff`` ``<-`` `[`pathagreement`](https://www.serdarbalci.com/OncoPath/reference/pathagreement.md)`(`\
`  data              ``=`` ``ihc_reader_reproducibility``,`\
`  readerWorkflow    ``=`` ``"numeric_cutoff"``,`\
`  readerScores      ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"score1"``, ``"score2"``, ``"score3"``)``,`\
`  clinicalCutoff    ``=`` ``"50"``,`\
`  positiveRule      ``=`` ``"ge"``,`\
`  nearCutoffWidth   ``=`` ``"5"``,`\
`  referenceStandard ``=`` ``"reference"``,`\
`  referencePositive ``=`` ``"Present"``,`\
`  referenceNegative ``=`` ``"Absent"``,`\
`  referenceType     ``=`` ``"disease"``,`\
`  readerPopulation  ``=`` ``"both"``,`\
`  caseID            ``=`` ``"case_id"``,`\
`  readerCluster     ``=`` ``"patient_id"``,`\
`  readerBootstrap   ``=`` ``TRUE``,`\
`  bootstrapSamples  ``=`` ``500``,`\
`  seed              ``=`` ``42`\
`)`

### Reader Accuracy Against the Reference Standard

Use a separate reference column from the readings being evaluated.
Record how the reference was established and whether the reference
assessment was independent. A separate column can still encode a
consensus that incorporates the index readers. For a comparator, report
positive and negative percent agreement (PPA and NPA). PPA uses
comparator-positive cases as its denominator. Pairwise positive
agreement treats the two readers symmetrically and answers a different
question. See the [FDA guidance on comparing diagnostic
tests](https://www.fda.gov/regulatory-information/search-fda-guidance-documents/statistical-guidance-reporting-results-studies-evaluating-diagnostic-tests-guidance-industry-and-fda).

Each reader has `174` usable readings (`6` missing out of `180`
specimens) across `90` patient clusters. Because two specimens share
each `patient_id`, confidence intervals resample whole patient clusters
(`readerCluster = "patient_id"`). These are the available-case rows.

     reader population   n units            metric estimate lower upper               status
     score1  available 174    90       sensitivity    0.709 0.583 0.833 Percentile bootstrap
     score1  available 174    90       specificity    0.943 0.892 0.988 Percentile bootstrap
     score1  available 174    90 balanced_accuracy    0.826 0.762 0.889 Percentile bootstrap
     score2  available 174    90       sensitivity    0.699 0.576 0.821 Percentile bootstrap
     score2  available 174    90       specificity    0.923 0.854 0.988 Percentile bootstrap
     score2  available 174    90 balanced_accuracy    0.811 0.741 0.878 Percentile bootstrap
     score3  available 174    90       sensitivity    0.790 0.667 0.890 Percentile bootstrap
     score3  available 174    90       specificity    0.742 0.641 0.826 Percentile bootstrap
     score3  available 174    90 balanced_accuracy    0.766 0.691 0.835 Percentile bootstrap

For `score1`, 61 of 86 reference-positive specimens tested positive and
83 of 88 reference-negative specimens tested negative. Select **Both
populations** for **Accuracy case population** to compare those results
with the **shared** rows. The 162 specimens from 84 patients with all
three readings give `score1` sensitivity of 75.6% and specificity of
94.0%. A change in the set of specimens can change both estimates even
when the cutoff stays fixed. Use the same cases for a descriptive
comparison of readers. Separate intervals for each reader do not test a
paired difference.

### Agreement Overall vs. Near the Clinical Cutoff

Comparing `score1` and `score2` (`cutoffAgreementTable`) shows why
overall agreement can mask borderline instability:

                 pair       population   n units             metric estimate  lower upper
     score1 vs score2 All paired cases 168    87 observed_agreement    0.857  0.793 0.916
     score1 vs score2 All paired cases 168    87        discordance    0.143  0.084 0.207
     score1 vs score2 All paired cases 168    87              kappa    0.699  0.561 0.823
     score1 vs score2      Near cutoff  55    42 observed_agreement    0.600  0.449 0.736
     score1 vs score2      Near cutoff  55    42        discordance    0.400  0.264 0.551
     score1 vs score2      Near cutoff  55    42              kappa    0.200 -0.082 0.470

Across all 168 paired specimens, agreement is `85.7%` (kappa `0.699`).
Among the 55 specimens where either reader scored within `50 +/- 5`,
observed agreement falls to `60.0%` (`40.0%` discordance, kappa
`0.200`). Reporting both populations keeps borderline uncertainty
visible. The pair table needs both readings from that pair. It does not
require the third reader or a reference value. This explains why it
contains 168 specimens while the shared accuracy table contains 162.

### Comparing Original Grades With Binary Calls

In **Ordinal cutoff and adjacent categories**, inspect the level order
`Absent < Weak < Moderate < Strong`. Set **Ordinal boundary category**
to `Moderate` and **Near-cutoff categories** to `Weak;Moderate`. Either
of these grades from either reader puts a determinate pair in the
near-cutoff subset.

\
`res_ord`` ``<-`` `[`pathagreement`](https://www.serdarbalci.com/OncoPath/reference/pathagreement.md)`(`\
`  data ``=`` ``ihc_reader_reproducibility``,`\
`  readerWorkflow ``=`` ``"ordinal_cutoff"``,`\
`  vars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"grade1"``, ``"grade2"``, ``"grade3"``)``,`\
`  ordinalCutoff ``=`` ``"Moderate"``, positiveRule ``=`` ``"ge"``,`\
`  nearCutoffLevels ``=`` ``"Weak;Moderate"``, wght ``=`` ``"squared"``,`\
`  referenceStandard ``=`` ``"reference"``, referenceType ``=`` ``"disease"``,`\
`  referencePositive ``=`` ``"Present"``, referenceNegative ``=`` ``"Absent"``,`\
`  caseID ``=`` ``"case_id"``, readerCluster ``=`` ``"patient_id"``,`\
`  readerBootstrap ``=`` ``TRUE``, bootstrapSamples ``=`` ``500``, seed ``=`` ``42`\
`)`\
`res_ord``$``readerOriginalAgreement``$``asDF`

For `grade1` and `grade2`, quadratic-weighted kappa across the original
four grades is 0.688. After classifying Moderate and Strong as positive,
binary kappa is 0.699 on the same 168 specimens. A change from Moderate
to Strong affects the original grade only. A change from Weak to
Moderate also crosses the cutoff. Here the near-cutoff subset contains
154 specimens, so the ordinal band selects a much larger group than the
numeric band.

### Tracking Nondiagnostic and Indeterminate Calls

When readers can record an indeterminate or nondiagnostic call, declare
it explicitly with `readerNondiagnostic = TRUE` and
`readerNondiagnosticLevel` and enable
`readerAllObservedAgreement = TRUE`. Determinate sensitivity/specificity
excludes indeterminate calls, while the all-observed agreement table
(`readerObservedAgreement`, shown when
`readerAllObservedAgreement = TRUE`) retains them in the observed
reference denominators so indeterminate rate and definitive agreement
are both reported transparently:

\
`res_nd`` ``<-`` `[`pathagreement`](https://www.serdarbalci.com/OncoPath/reference/pathagreement.md)`(`\
`  data                       ``=`` ``ihc_reader_reproducibility``,`\
`  readerWorkflow             ``=`` ``"binary"``,`\
`  vars                       ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"call1"``, ``"call2"``, ``"call3"``)``,`\
`  readerPositive             ``=`` ``"Positive"``,`\
`  readerNegative             ``=`` ``"Negative"``,`\
`  readerNondiagnostic        ``=`` ``TRUE``,`\
`  readerNondiagnosticLevel   ``=`` ``"Indeterminate"``,`\
`  readerAllObservedAgreement ``=`` ``TRUE``,`\
`  referenceStandard          ``=`` ``"reference"``,`\
`  referencePositive          ``=`` ``"Present"``,`\
`  referenceNegative          ``=`` ``"Absent"``,`\
`  referenceType              ``=`` ``"disease"``,`\
`  caseID                     ``=`` ``"case_id"``,`\
`  readerCluster              ``=`` ``"patient_id"``,`\
`  readerBootstrap            ``=`` ``TRUE``,`\
`  bootstrapSamples           ``=`` ``500``,`\
`  seed                       ``=`` ``42`\
`)`

For `call1`, five readings are missing and two are `Indeterminate`. The
determinate table therefore uses 173 specimens, with 60/85 positive
matches and 83/88 negative matches. The all-observed table keeps the two
indeterminate calls in their reference groups, one positive and one
negative. The matching counts stay the same, but the rates become 60/86
and 83/89. The determinate-result yield is 173/175 (98.9%) and
definitive agreement is 143/175 (81.7%). Report the numbers and reasons
for missing and indeterminate results separately, as discussed in [STARD
2015, items 15 and
16](https://pmc.ncbi.nlm.nih.gov/articles/PMC5128957/).

### Check identifiers and boundaries

Import long or zero-padded IDs as text. A patient can contribute several
cases, so keep the case ID for matching and the patient ID for
resampling. Once an import has rounded an identifier, the original
digits cannot be recovered. With a strict greater-than cutoff, the exact
cutoff is negative. Inspect the stored score when a displayed rounded
value appears inconsistent with a call. In wide ordinal analyses, enter
both reader names for a transition comparison.

### Paired-Modality Long-Format Studies

When the same readers evaluate the same cases under two modalities (for
example glass slide vs. whole-slide digital image, or unaided
vs. AI-assisted reading), choose `readerFormat = "long"` and specify
`caseID`, `readerID`, `modality`, `rating`, `baselineModality`, and
`comparisonModality`. Enable `readerModalityComparison = TRUE` to
estimate paired differences in percentage points on the exact matched
case grid (with whole-case or patient-cluster bootstrap intervals) and
`readerTransitions = TRUE` (for `ordinal_cutoff`) to summarize
directional grade and threshold-crossing transitions.

## Interpreting Results and Key Caveats

- **Prevalence and marginal bias**: Cohen’s and Fleiss’ kappa can be
  paradoxically low when one category dominates even though observed
  agreement is high. Inspect observed agreement, Gwet’s AC1/AC2, and
  PABAK alongside kappa rather than relying on one number.
- **Reference interpretation**: Set `referenceType` honestly (`disease`
  for an established disease reference standard; `consensus` or `method`
  for an expert panel or comparison method). In comparator modes, the
  tables label proportions as **PPA** (positive percent agreement) and
  **NPA** (negative percent agreement) rather than diagnostic
  sensitivity and specificity, because agreement with a comparator does
  not establish true disease status.
- **Fixed readers and cluster bootstrap**: Reader-workflow intervals
  treat the selected readers as fixed and resample cases or patient
  clusters. They do not generalize to untested readers, and percentile
  cluster bootstrap intervals are exploratory (undercoverage can occur
  with few clusters or rare categories).
- **Krippendorff’s alpha measurement level**: For unordered text factor
  variables, `ordinal`, `interval`, and `ratio` settings downgrade to
  `nominal` with a warning because text labels have no declared order or
  metric spacing; ordered non-numeric factors downgrade
  `interval`/`ratio` to `ordinal`; factors whose labels parse as numeric
  values retain `interval`/`ratio` (ratio requires non-negative values).
  In [Krippendorff’s
  calculation](https://www.asc.upenn.edu/sites/default/files/2021-03/Computing%20Krippendorff%27s%20Alpha-Reliability.pdf),
  a case with at least two observed ratings contributes in proportion to
  the number of ratings it received. A single rating provides no pair
  and is excluded. Alpha is undefined when all usable ratings fall in
  one category. Fleiss’ and Conger’s kappa use cases rated by all
  readers.
- **Intraclass correlation coefficient (ICC)**: `icc = TRUE` reports
  ICC(2,1) alongside the agreement coefficients (Koo & Li, 2016). It
  needs every rater column set to the Ordinal measure type with the
  levels in the same clinical order, and it is computed on the level
  codes (1, 2, 3, …), which treats adjacent categories as equally
  spaced. A rater who never used a level is still placed on the common
  scale. Conflicting level orders fall back to nominal statistics, and
  no ICC is reported. Numeric score columns are not accepted as rater
  variables.
- **Heatmap palette & nondiagnostic validation (1.2.0)**:
  `heatmapTheme = "jamovi"` (**jamovi (follow global)**) follows the
  palette chosen in jamovi’s settings (default remains viridis). In
  reader workflows with nondiagnostic tracking, mistyped factor labels
  are rejected with the available levels listed, and `numeric_cutoff`
  requires a single finite numeric nondiagnostic code.
- **Comparator-mode labeling**: When `referenceType` is `"consensus"` or
  `"method"`, all comparison tables and confusion-matrix labels use
  comparator terminology (`Kappa vs Comparator`, `Concordance Level`,
  `PPA`/`NPA`, `Mean PPA and NPA`).
- **Landis-Koch bands are conventions**: Labels such as “Moderate” or
  “Substantial” are generic benchmarks, not clinical acceptance
  criteria. Define the acceptable error or discordance rate for the
  clinical decision before inspecting the results.

## References

1.  Cohen J. A coefficient of agreement for nominal scales. *Educ
    Psychol Meas*. 1960;20(1):37-46.
2.  Fleiss JL. Measuring nominal scale agreement among many raters.
    *Psychol Bull*. 1971;76(5):378-382.
3.  Conger AJ. Integration and generalization of kappas for multiple
    raters. *Psychol Bull*. 1980;88(2):322-328.
4.  Landis JR, Koch GG. The measurement of observer agreement for
    categorical data. *Biometrics*. 1977;33(1):159-174.
5.  Krippendorff K. *Content Analysis: An Introduction to Its
    Methodology*. 2nd ed. Sage; 2004.
6.  Gwet KL. Computing inter-rater reliability and its variance in the
    presence of high agreement. *Br J Math Stat Psychol*.
    2008;61(1):29-48.
7.  Usubutun A, Mutter GL, Saglam A, et al. Reproducibility of
    endometrial intraepithelial neoplasia diagnosis is good, but
    influenced by the diagnostic style of pathologists. *Mod Pathol*.
    2012;25(6):877-884.
8.  Koo TK, Li MY. A guideline of selecting and reporting intraclass
    correlation coefficients for reliability research. *J Chiropr Med*.
    2016;15(2):155-163.
