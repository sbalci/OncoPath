# Pathology Interrater Reliability

Agreement among two or more pathologists on categorical or ordinal
ratings: Cohen's kappa (unweighted, linear or quadratic weights),
Fleiss' and Conger's kappa, Krippendorff's alpha, Gwet's AC1/AC2, PABAK,
ICC, consensus scoring and Usubutun diagnostic style clustering.
Optional independent-reader workflows report accuracy against a
reference and binary, ordinal or numeric cutoff disagreement, including
near-cutoff discordance, nondiagnostic calls, paired-modality
comparisons and patient-cluster bootstrap intervals.

## Usage

``` r
pathagreement(
  data,
  vars = NULL,
  sft = FALSE,
  heatmap = FALSE,
  heatmapDetails = FALSE,
  heatmapTheme = "viridis",
  wght = "unweighted",
  exct = FALSE,
  multiraterMethod = "auto",
  fleissCI = TRUE,
  kripp = FALSE,
  krippMethod = "nominal",
  consensus = FALSE,
  consensus_method = "majority",
  tie_breaking = "exclude",
  show_consensus_table = FALSE,
  showClinicalSummary = FALSE,
  showAboutAnalysis = FALSE,
  showAssumptions = FALSE,
  showWeightedKappaGuide = FALSE,
  showStatisticalGlossary = FALSE,
  styleDistanceMetric = "agreement",
  raterCharacteristics = FALSE,
  identifyDiscordantCases = FALSE,
  caseID = NULL,
  icc = FALSE,
  bootstrap = FALSE,
  bootstrapCIType = "bca",
  bootstrapSamples = 1000,
  seed = 42,
  pairwiseAnalysis = FALSE,
  categoryAnalysis = FALSE,
  outlierAnalysis = FALSE,
  pathologyContext = FALSE,
  gwetAC = FALSE,
  pabak = FALSE,
  sampleSizePlanning = FALSE,
  targetKappa = 0.8,
  targetPrecision = 0.1,
  raterBiasAnalysis = FALSE,
  agreementTrendAnalysis = FALSE,
  sequenceVariable = NULL,
  caseDifficultyScoring = FALSE,
  agreementStabilityAnalysis = FALSE,
  performClustering = FALSE,
  clusteringMethod = "ward",
  nStyleGroups = 3,
  autoSelectGroups = FALSE,
  showClusteringHeatmap = TRUE,
  heatmapColorScheme = "diagnostic",
  identifyDiscordant = FALSE,
  discordantThreshold = 0.5,
  referenceStandard = NULL,
  useMetadataRows = FALSE,
  showInlineComments = FALSE,
  showClusteringInterpretation = FALSE,
  readerWorkflow = "off",
  readerScores = NULL,
  readerPositive = "",
  readerNegative = "",
  referenceAccuracy = TRUE,
  referencePositive = "",
  referenceNegative = "",
  readerPopulation = "available",
  clinicalCutoff = "",
  positiveRule = "ge",
  nearCutoffWidth = "",
  ordinalCutoff = "",
  nearCutoffLevels = "",
  readerPairs = "all",
  readerPair1 = NULL,
  readerPair2 = NULL,
  readerCaseLimit = 50,
  readerCluster = NULL,
  readerIntervals = TRUE,
  readerBootstrap = FALSE,
  readerConfidence = 0.95,
  showKappaBalanced = FALSE,
  compositeReader = NULL,
  referenceType = "legacy",
  referenceDescription = "",
  targetDefinition = "",
  readerNondiagnostic = FALSE,
  readerNondiagnosticLevel = "",
  readerAllObservedAgreement = FALSE,
  readerFormat = "wide",
  readerID = NULL,
  modality = NULL,
  rating = NULL,
  baselineModality = "",
  comparisonModality = "",
  readerModalityComparison = FALSE,
  modalityPopulation = "determinate",
  readerTransitions = FALSE,
  transitionBaseline = NULL,
  transitionComparison = NULL
)
```

## Arguments

- data:

  The data as a data frame. Each row represents a case/subject, and
  columns represent different raters/observers.

- vars:

  Variables representing different raters/observers. Each variable
  should contain the ratings/diagnoses given by each observer for the
  same set of cases.

- sft:

  Show frequency tables for each rater and cross-tabulation tables for
  pairwise comparisons.

- heatmap:

  Show agreement heatmap visualization with color-coded agreement
  levels.

- heatmapDetails:

  Show kappa values as text on the agreement heatmap for all rater
  pairs.

- heatmapTheme:

  Choose color scheme for the agreement heatmap visualization.

- wght:

  Weighting scheme for kappa analysis. Use 'squared' or 'equal' only
  with ordinal variables. Weighted kappa accounts for the degree of
  disagreement.

- exct:

  Report Conger's (1980) kappa instead of Fleiss' kappa for 3 or more
  raters. Conger's kappa uses each rater's own category proportions; it
  is a different estimator, not a more precise version of Fleiss' kappa.

- multiraterMethod:

  Choose specific method for multi-rater agreement analysis or use
  automatic selection.

- fleissCI:

  Calculate 95 percent confidence intervals for the kappa coefficients.
  Cohen's kappa uses the non-null asymptotic standard error with a
  normal interval; Fleiss' and Conger's kappa use the irrCAC
  linearization standard error with a t distribution on n - 1 degrees of
  freedom.

- kripp:

  Calculate Krippendorff's alpha for factor ratings using the selected
  disagreement function. Cases with at least two observed ratings are
  used, including cases with missing ratings from one or more other
  raters.

- krippMethod:

  Measurement level for Krippendorff's alpha calculation. Choose based
  on your data type.

- consensus:

  Perform consensus scoring analysis to determine agreed-upon ratings
  from multiple raters.

- consensus_method:

  Method for determining consensus scores from multiple raters.

- tie_breaking:

  How to handle cases where no consensus can be reached using the
  selected method.

- show_consensus_table:

  Display detailed consensus scoring results including individual rater
  scores and consensus outcomes.

- showClinicalSummary:

  Show clinical summary with plain-language interpretation of agreement
  statistics and their practical implications.

- showAboutAnalysis:

  Show educational information about inter-rater reliability analysis,
  when to use it, and what the outputs mean.

- showAssumptions:

  Show important assumptions, data requirements, common pitfalls, and
  interpretation guidelines for the analysis.

- showWeightedKappaGuide:

  Show explanatory guide for weighted kappa options, including when to
  use linear vs quadratic weighting schemes.

- showStatisticalGlossary:

  Show glossary of statistical terms (kappa, ICC, alpha, etc.) with
  clinical interpretations and usage guidelines.

- styleDistanceMetric:

  Distance metric for measuring diagnostic similarity between raters for
  style clustering. Correlation uses one minus signed Spearman
  correlation, so reversed rating patterns remain dissimilar. Numeric
  distances require ordered factors with identical category order;
  otherwise percentage disagreement is used.

- raterCharacteristics:

  Include rater background characteristics (experience, training,
  institution) in style analysis.

- identifyDiscordantCases:

  Identify cases that distinguish different diagnostic styles - useful
  for training and consensus development.

- caseID:

  Optional variable containing case identifiers. Case outputs retain
  these identifiers after missing ratings and metadata rows are
  excluded. Without an identifier, original row positions are shown.

- icc:

  Calculate ICC(2,1) from the numeric codes of ordered-factor ratings.
  Nominal and continuous variables are not accepted by this analysis.

- bootstrap:

  Calculate bootstrap confidence intervals for Krippendorff's alpha and
  mean rater kappa against a reference standard within each style group.
  Reference-comparison intervals resample whole cases, holding the
  observed raters and style groups fixed.

- bootstrapCIType:

  Method used for bootstrap confidence intervals. BCa adjusts for
  bootstrap bias and skewness using leave-one-case-out estimates. If BCa
  cannot be estimated, the analysis reports a percentile interval and
  explains the fallback.

- bootstrapSamples:

  Number of bootstrap samples for every resampled interval in this
  analysis (Krippendorff's alpha, agreement stability, style-group
  comparisons and the reader-workflow case or patient-cluster
  bootstrap).

- seed:

  Seed for every resampling step in this analysis (Krippendorff's alpha
  confidence interval, agreement stability, style-group and
  reader-workflow bootstrap intervals, and simulated Fisher p-values) so
  that results are reproducible.

- pairwiseAnalysis:

  Detailed agreement analysis for each rater pair. Each pair uses all
  cases rated by both raters, so pair-specific sample sizes can differ.

- categoryAnalysis:

  Agreement analysis for each diagnostic category separately.

- outlierAnalysis:

  Identify cases with unusually poor agreement across raters.

- pathologyContext:

  Calculate pathology-specific metrics including diagnostic accuracy,
  sensitivity, and specificity when gold standard is available.

- gwetAC:

  Calculate Gwet's AC1 and AC2 coefficients, which are more robust than
  kappa for high agreement scenarios and less affected by prevalence.

- pabak:

  Calculate Prevalence-Adjusted Bias-Adjusted Kappa (PABAK) to address
  prevalence and bias issues in agreement studies.

- sampleSizePlanning:

  Perform sample size planning calculations for agreement studies with
  specified precision requirements.

- targetKappa:

  Target kappa value for sample size planning calculations. Values must
  be strictly between 0 and 1 because the confidence interval must
  extend on both sides of the target. The target precision must also be
  smaller than both the target and 1 minus the target.

- targetPrecision:

  Half-width of the 95 percent confidence interval for kappa that the
  study should achieve, for example 0.1 for kappa 0.8 +/- 0.1.

- raterBiasAnalysis:

  For each rater, show disagreement with the most common rating of the
  other raters and differences in category use. This peer comparison
  cannot establish which rating is correct, even if a reference is
  selected separately.

- agreementTrendAnalysis:

  Describe how agreement changes over time or case sequence. The
  analysis cannot distinguish learning or fatigue from changes in case
  mix or difficulty. Select a sequence variable to define the order
  explicitly; otherwise the current dataset row order is used.

- sequenceVariable:

  Optional variable defining case order for agreement trend analysis,
  such as assessment date, training sequence, or case number. Ties
  retain dataset order; missing sequence values are excluded from trend
  calculations.

- caseDifficultyScoring:

  Difficulty of each case from the share of raters who chose the most
  common rating.

- agreementStabilityAnalysis:

  Bootstrap-based stability measures to assess the consistency of
  agreement statistics across different samples.

- performClustering:

  Identify diagnostic style groups among raters using hierarchical
  clustering. Implements methodology from Usubutun et al. (2012) Modern
  Pathology. Clusters raters based on diagnosis pattern similarity to
  reveal systematic differences in diagnostic approach.

- clusteringMethod:

  Hierarchical clustering linkage method. Ward's method minimizes
  within-group variance and is recommended for identifying distinct
  diagnostic styles (Usubutun 2012).

- nStyleGroups:

  Number of groups to form from patterns of category use. The default is
  three. Group membership alone cannot establish diagnostic accuracy.

- autoSelectGroups:

  Use silhouette method or within-cluster sum of squares to
  automatically determine optimal number of style groups.

- showClusteringHeatmap:

  Display Raters by Cases heatmap with hierarchical dendrograms showing
  diagnostic patterns and style groups.

- heatmapColorScheme:

  Color scheme for clustering heatmap. Diagnostic uses distinct colors
  per category as in Usubutun (2012).

- identifyDiscordant:

  Flag cases with high inter-rater disagreement that distinguish
  diagnostic style groups. These cases are useful for training and
  quality assurance discussions.

- discordantThreshold:

  For each case and each pair of style groups, calculate the proportion
  of cross-group rater pairs that disagree. Flag the case when the
  largest such proportion reaches this threshold. For example, a group
  of two unanimous raters and a single rater with a different rating
  score 1.

- referenceStandard:

  Expert consensus or reference standard diagnosis. Used to compare
  style groups and identify which group aligns most closely with expert
  judgment. Cases with missing reference ratings are omitted from
  reference comparisons but retained in interrater agreement analyses
  when all rater ratings are present.

- useMetadataRows:

  Enable extraction of rater characteristics from special metadata rows
  in the dataset. A case ID variable must be selected, and metadata rows
  should have identifiers starting with "META\_" (e.g., META_experience,
  META_specialty). Values in rater columns will be extracted as
  characteristics for association testing.

- showInlineComments:

  Show detailed statistical explanations and interpretations inline with
  results for educational purposes.

- showClusteringInterpretation:

  Display explanatory guide for interpreting clustering results,
  diagnostic style groups, and discordant cases. Useful for
  understanding clinical implications.

- readerWorkflow:

  Standard agreement preserves existing analyses. Reader diagnostics
  report accuracy and agreement on explicitly classified independent
  readings.

- readerScores:

  One numeric column per independent reader, on the same score scale.

- readerPositive:

  Exact positive label shared by binary reader columns. Other labels are
  excluded as indeterminate.

- readerNegative:

  Exact negative label shared by binary reader columns.

- referenceAccuracy:

  Compute each reader against the optional reference; agreement remains
  available without a reference.

- referencePositive:

  Exact positive reference classification.

- referenceNegative:

  Exact negative reference classification; other labels are excluded.

- readerPopulation:

  Available uses each reader and reference. Shared requires all selected
  readers and reference.

- clinicalCutoff:

  Enter one finite numeric threshold; blank means no cutoff has been
  specified.

- positiveRule:

  The exact inequality is applied to every reader. Ordinal comparisons
  use declared level order.

- nearCutoffWidth:

  Nonnegative distance on either side of the numeric cutoff. A pair is
  near cutoff if either reader falls in this inclusive band.

- ordinalCutoff:

  Exact boundary label from the common declared ordered scale.

- nearCutoffLevels:

  Exact ordinal category labels separated by semicolons in the
  interface; R callers can also separate labels by newlines. Either
  reader in this set defines the pair-specific near-cutoff subset.

- readerPairs:

  Choose all pairs or one named pair. One pair is required for the
  exploratory composite.

- readerPair1:

  First reader of the selected pair, one of the selected reader columns.

- readerPair2:

  Second reader of the selected pair, one of the selected reader
  columns.

- readerCaseLimit:

  Limit the displayed list across pairs; all cases still contribute to
  aggregate estimates.

- readerCluster:

  Repeated specimens from a patient must share this ID. Estimates remain
  specimen-weighted; intervals resample whole clusters.

- readerIntervals:

  Independent-case proportions use exact binomial intervals. Other
  metrics need bootstrap.

- readerBootstrap:

  Resample complete case rows or patient clusters for fixed selected
  readers. Undefined or constant draws suppress the affected interval.

- readerConfidence:

  Confidence level for the new reader workflow.

- showKappaBalanced:

  Module-specific exploratory score sqrt(BA \* Cohen's kappa), with BA
  from the explicitly selected reader on the pair/reference common
  cases. No clinical acceptance thresholds.

- compositeReader:

  Which member of the selected pair supplies balanced accuracy for the
  exploratory score.

- referenceType:

  .

- referenceDescription:

  .

- targetDefinition:

  .

- readerNondiagnostic:

  .

- readerNondiagnosticLevel:

  .

- readerAllObservedAgreement:

  Separate estimates on observed readings with an eligible reference.
  Missing readings are excluded; ordinary binary estimates remain
  conditional on determinate calls.

- readerFormat:

  .

- readerID:

  .

- modality:

  .

- rating:

  .

- baselineModality:

  .

- comparisonModality:

  .

- readerModalityComparison:

  A prespecified comparison minus baseline contrast on complete matched
  cases with equal fixed-reader weights. Intervals resample whole cases
  or patients; no random-reader inference or p-values.

- modalityPopulation:

  .

- readerTransitions:

  .

- transitionBaseline:

  Reader column that supplies the first reading of an ordered category
  transition.

- transitionComparison:

  Reader column that supplies the second reading of an ordered category
  transition.

## Value

A results object containing:

|  |  |  |  |  |  |
|----|----|----|----|----|----|
| `results$todo` |  |  |  |  | a html |
| `results$overviewTable` |  |  |  |  | a table |
| `results$kappaTable` |  |  |  |  | a table |
| `results$iccTable` |  |  |  |  | a table |
| `results$pairwiseTable` |  |  |  |  | a table |
| `results$categoryTable` |  |  |  |  | a table |
| `results$outlierTable` |  |  |  |  | a table |
| `results$diagnosticAccuracyTable` |  |  |  |  | a table |
| `results$diagnosticStyleTable` |  |  |  |  | a table |
| `results$styleSummaryTable` |  |  |  |  | a table |
| `results$discordantCasesTable` |  |  |  |  | a table |
| `results$krippTable` |  |  |  |  | a table |
| `results$consensusTable` |  |  |  |  | a table |
| `results$consensusSummary` |  |  |  |  | a table |
| `results$heatmapPlot` |  |  |  |  | an image |
| `results$pairwisePlot` |  |  |  |  | an image |
| `results$categoryPlot` |  |  |  |  | an image |
| `results$confusionMatrixPlot` |  |  |  |  | an image |
| `results$diagnosticStyleDendrogram` |  |  |  |  | an image |
| `results$diagnosticStyleHeatmap` |  |  |  |  | an image |
| `results$diagnosticStyleCombined` |  |  |  |  | an image |
| `results$raterFrequencyTables$frequencyTable` |  |  |  |  | a table |
| `results$crosstabTable` |  |  |  |  | a table |
| `results$clinicalSummary` |  |  |  |  | a html |
| `results$reportTemplate` |  |  |  |  | a html |
| `results$aboutAnalysis` |  |  |  |  | a html |
| `results$assumptions` |  |  |  |  | a html |
| `results$weightedKappaGuide` |  |  |  |  | a html |
| `results$statisticalGlossary` |  |  |  |  | a html |
| `results$gwetACTable` |  |  |  |  | a table |
| `results$pabakTable` |  |  |  |  | a table |
| `results$sampleSizeTable` |  |  |  |  | a table |
| `results$raterBiasTable` |  |  |  |  | a table |
| `results$agreementTrendTable` |  |  |  |  | a table |
| `results$caseDifficultyTable` |  |  |  |  | a table |
| `results$stabilityTable` |  |  |  |  | a table |
| `results$trendPlot` |  |  |  |  | an image |
| `results$biasPlot` |  |  |  |  | an image |
| `results$difficultyPlot` |  |  |  |  | an image |
| `results$inlineComments` |  |  |  |  | a html |
| `results$styleGroupSummary` |  |  |  |  | a table |
| `results$styleGroupProfiles` |  |  |  |  | a table |
| `results$discordantCasesCluster` |  |  |  |  | a table |
| `results$characteristicAssociations` |  |  |  |  | a table |
| `results$referenceComparison` |  |  |  |  | a table |
| `results$clusteringHeatmap` |  |  |  |  | Heatmap showing diagnostic patterns with dual dendrograms (raters and cases) |
| `results$clusterDendrogram` |  |  |  |  | Dendrogram showing hierarchical relationships between raters |
| `results$silhouettePlot` |  |  |  |  | Silhouette plot showing cluster separation and cohesion |
| `results$clusteringInterpretation` |  |  |  |  | Explanatory guide for understanding diagnostic style groups and cluster results |
| `results$readerSettings` |  |  |  |  | a table |
| `results$readerDataSummary` |  |  |  |  | a table |
| `results$readerAccuracyTable` |  |  |  |  | a table |
| `results$cutoffAgreementTable` |  |  |  |  | a table |
| `results$readerOriginalAgreement` |  |  |  |  | a table |
| `results$cutoffDisagreementCases` |  |  |  |  | a table |
| `results$kappaBalancedTable` |  |  |  |  | a table |
| `results$readerAvailability` |  |  |  |  | a table |
| `results$readerMapping` |  |  |  |  | a table |
| `results$readerObservedAgreement` |  |  |  |  | a table |
| `results$readerModalitySummary` |  |  |  |  | a table |
| `results$readerModalityContrast` |  |  |  |  | a table |
| `results$readerTransitionsTable` |  |  |  |  | a table |
| `results$readerTransitionMatrix` |  |  |  |  | a table |
| `results$pathReferenceDefinition` |  |  |  |  | a table |
| `results$readerReferenceExclusions` |  |  |  |  | a table |

Tables can be converted to data frames with `asDF` or
[`as.data.frame`](https://rdrr.io/r/base/as.data.frame.html). For
example:

`results$overviewTable$asDF`

`as.data.frame(results$overviewTable)`

## Examples

``` r
if (FALSE) { # \dontrun{
data('ihc_reader_reproducibility', package = 'OncoPath')
pathagreement(ihc_reader_reproducibility,
    readerWorkflow = 'numeric_cutoff',
    readerScores = c('score1', 'score2', 'score3'),
    clinicalCutoff = '50', positiveRule = 'ge', nearCutoffWidth = '5',
    referenceStandard = 'reference', referencePositive = 'Present',
    referenceNegative = 'Absent', caseID = 'case_id',
    readerCluster = 'patient_id', readerBootstrap = TRUE,
    bootstrapSamples = 1000, seed = 42)
} # }
```
