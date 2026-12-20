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

If you have continuous regional measurements from the same tumor (for
example whole-section vs. core-biopsy Ki-67 percentages), use **IHC
Heterogeneity Analysis** (`ihcheterogeneity`) instead.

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
`  fleissCI          ``=`` ``TRUE``,`\
`  kripp             ``=`` ``TRUE``,`\
`  krippMethod       ``=`` ``"ordinal"``,`\
`  gwetAC            ``=`` ``TRUE``,`\
`  pabak             ``=`` ``TRUE``,`\
`  consensus         ``=`` ``TRUE``,`\
`  consensus_method  ``=`` ``"majority"``,`\
`  performClustering ``=`` ``TRUE``,`\
`  nStyleGroups      ``=`` ``3`\
`)`

With these data (`OncoPath` 1.2.0):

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
  - **PABAK**: `0.565` (pairwise observed agreement `Po = 0.710`).
- **Ordinal coefficients** give partial credit for adjacent-grade
  disagreements. Gwet’s AC2 and weighted Cohen’s kappa preserve the full
  declared category order (including any unused intermediate level);
  Krippendorff’s ordinal alpha weights ranks by observed marginal
  counts, so an unused intermediate level has no effect on it:
  - **Krippendorff’s alpha (ordinal)**: `0.682`.
  - **Gwet’s AC2 (ordinal weights)**: `0.704` (95% CI `0.652` to
    `0.755`, Substantial).
- **Diagnostic style clustering** (`performClustering = TRUE`, Ward
  linkage, 3 groups) separates three rater clusters with distinct
  diagnostic patterns:
  - `Style 1`: `A, B, C, D, E, F, G, H` (8 raters, mean within-group
    agreement `77.7%`).
  - `Style 2`: `I, J` (2 raters, `73.8%`).
  - `Style 3`: `K, L` (2 raters, `70.0%`).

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
`#>                method     kappa         se  ci_lower  ci_upper       z            p interpretation`\
`#> "cohens" Cohen's Kappa 0.8019189 0.04996694 0.7039855 0.8998523 7.17478 7.242333e-13 Almost Perfect`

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
positive and negative percent agreement rather than disease sensitivity
and specificity.

Each reader has `174` usable readings (`6` missing out of `180`
specimens) across `90` patient clusters. Because two specimens share
each `patient_id`, confidence intervals resample whole patient clusters
(`readerCluster = "patient_id"`):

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

`score3` shows higher sensitivity (`79.0%`) but lower specificity
(`74.2%`) than `score1` and `score2`, illustrating a reader-level
operating-point shift that an overall agreement coefficient alone does
not reveal.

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
visible.

### Tracking Nondiagnostic and Indeterminate Calls

When readers can record an indeterminate or nondiagnostic call, declare
it explicitly with `readerNondiagnostic = TRUE` and
`readerNondiagnosticLevel` and enable
`readerAllObservedAgreement = TRUE`. Determinate sensitivity/specificity
excludes indeterminate calls, while `readerObservedAgreement` retains
them in the observed reference denominators so indeterminate rate and
definitive agreement are both reported transparently:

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
`  readerCluster              ``=`` ``"patient_id"`\
`)`

For `call1`, 2 of 175 observed readings are `Indeterminate`
(determinate-result yield `98.9%`), and definitive agreement across all
175 observed readings with an eligible reference is `81.7%` (`143/175`).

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
  Krippendorff’s alpha uses cases with at least two observed ratings
  (allowing partial ratings), whereas Fleiss’ and Conger’s kappa use
  complete cases rated by all raters.
- **Intraclass correlation coefficient (ICC)**: Set `icc = TRUE` on
  shared ordinal or numeric scales to report ICC(2,1) alongside
  agreement coefficients (Koo & Li, 2016).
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
