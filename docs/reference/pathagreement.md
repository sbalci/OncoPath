# Pathology Interrater Reliability

Interrater reliability analysis including Cohen's kappa (2 raters),
Fleiss' kappa (3+ raters), Krippendorff's alpha, and consensus analysis.
Provides agreement statistics, visualization, and clinical
interpretation for categorical rating data. Optional independent-reader
workflows report disease-positive accuracy and binary, ordinal or
numeric cutoff disagreement with explicit case populations and
exploratory cluster intervals. The default retains standard categorical
agreement.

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
  readerPair1 = "",
  readerPair2 = "",
  readerCaseLimit = 50,
  readerCluster = NULL,
  readerIntervals = TRUE,
  readerBootstrap = FALSE,
  readerConfidence = 0.95,
  showKappaBalanced = FALSE,
  compositeReader = "",
  readerCode = FALSE,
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
  transitionBaseline = "",
  transitionComparison = ""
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

  Calculate 95 percent confidence intervals for Fleiss' kappa using
  asymptotic standard errors.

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

  Number of bootstrap samples for confidence interval calculation.

- seed:

  Seed for the bootstrap resampling (Krippendorff's alpha confidence
  interval and agreement stability) so that results are reproducible.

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

  For each rater, the share of cases on which their rating differs from
  the most common rating of the other raters, with any systematic over-
  or under-use of a category.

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

  Number of diagnostic style groups to identify. Original study found 3
  groups: conservative (under-diagnosis), moderate (majority), and
  sensitive (aligns with expert).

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

  Minimum disagreement proportion for flagging discordant cases. 0.5
  means at least 50 percent of raters disagreed with majority diagnosis.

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

  Exact name of the first selected reader column.

- readerPair2:

  Exact name of the second selected reader column.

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

- readerCode:

  Display the selected options as an R call using a data frame named
  your_data.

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

  .

- transitionComparison:

  .

## Value

A results object containing:

|  |  |  |  |  |  |
|----|----|----|----|----|----|
| `results$todo` |  |  |  |  | a html |
| `results$warnings` |  |  |  |  | a html |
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
| `results$readerRCode` |  |  |  |  | a preformatted |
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
# \donttest{
data('ihc_reader_reproducibility', package = 'OncoPath')
pathagreement(ihc_reader_reproducibility,
    readerWorkflow = 'numeric_cutoff',
    readerScores = c('score1', 'score2', 'score3'),
    clinicalCutoff = '50', positiveRule = 'ge', nearCutoffWidth = '5',
    referenceStandard = 'reference', referencePositive = 'Present',
    referenceNegative = 'Absent', caseID = 'case_id',
    readerCluster = 'patient_id', readerBootstrap = TRUE,
    bootstrapSamples = 1000, seed = 42)
#> 
#>  PATHOLOGY INTERRATER RELIABILITY
#> 
#>  INDIVIDUAL RATER FREQUENCIES
#> 
#>  Frequency Distribution                           
#>  ──────────────────────────────────────────────── 
#>    Rater    Category    Frequency    Percentage   
#>  ──────────────────────────────────────────────── 
#>  ──────────────────────────────────────────────── 
#> 
#> 
#>  Reader Analysis Settings                                                             
#>  ──────────────────────────────────────────────────────────────────────────────────── 
#>    Setting                     Value                                                  
#>  ──────────────────────────────────────────────────────────────────────────────────── 
#>    Status                      Ready                                                  
#>    Workflow                    numeric_cutoff                                         
#>    Readers                     score1, score2, score3                                 
#>    Rule                        Positive when score >= 50                              
#>    Reference                   Column: reference positive: Present negative: Absent   
#>    Population                  available                                              
#>    Ordinal order               Not selected                                           
#>    Near-cutoff definition      Either reader within 5 of cutoff (inclusive)           
#>    Sampling unit               Cluster: patient_id                                    
#>    Confidence level            0.95                                                   
#>    Bootstrap requested         TRUE                                                   
#>    Bootstrap draws             1000                                                   
#>    Seed                        42                                                     
#>    Case rows                   180                                                    
#>    Metadata rows removed       0                                                      
#>    Readers and weighting       Fixed selected readers; specimen-weighted estimates    
#>    Pair selection              All pairs                                              
#>    Display limit               50                                                     
#>    Case identifier             case_id                                                
#>    Reference interpretation    Not specified; interpretation must be declared         
#>    Reference description                                                              
#>    Target definition                                                                  
#>    Nondiagnostic label         Not declared                                           
#>    Input format                wide                                                   
#>  ──────────────────────────────────────────────────────────────────────────────────── 
#> 
#> 
#>  Reader Data and Exclusions                                   
#>  ──────────────────────────────────────────────────────────── 
#>    Reader       Total    Missing    Indeterminate    Usable   
#>  ──────────────────────────────────────────────────────────── 
#>    score1         180          6                0       174   
#>    score2         180          6                0       174   
#>    score3         180          6                0       174   
#>    Reference      180          0                0       180   
#>  ──────────────────────────────────────────────────────────── 
#> 
#> 
#>  Determinate Reader Comparison                                                                                                                                                                                                                                                                                                                     
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Reader    Population    N      Units    Excluded    Positive match    Reference positive, reader negative    Negative match    Reference negative, reader positive    Numerator    Denominator    Metric               Estimate     CI lower     CI upper     Attempted    Valid    Undefined    Boundary    Constant    Interval status        
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    score1    available     174       90           6                61                                     25                83                                      5           61             86    sensitivity          0.7093023    0.5795455    0.8295515         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1    available     174       90           6                61                                     25                83                                      5           83             88    specificity          0.9431818    0.8940980    0.9876543         1000     1000            0           5    FALSE       Percentile bootstrap   
#>    score1    available     174       90           6                61                                     25                83                                      5    .            .              balanced_accuracy    0.8262421    0.7591031    0.8874716         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score2    available     174       90           6                58                                     25                84                                      7           58             83    sensitivity          0.6987952    0.5746741    0.8157970         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score2    available     174       90           6                58                                     25                84                                      7           84             91    specificity          0.9230769    0.8461310    0.9798030         1000     1000            0           5    FALSE       Percentile bootstrap   
#>    score2    available     174       90           6                58                                     25                84                                      7    .            .              balanced_accuracy    0.8109361    0.7380206    0.8777640         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score3    available     174       90           6                64                                     17                69                                     24           64             81    sensitivity          0.7901235    0.6702074    0.8876433         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score3    available     174       90           6                64                                     17                69                                     24           69             93    specificity          0.7419355    0.6464489    0.8297872         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score3    available     174       90           6                64                                     17                69                                     24    .            .              balanced_accuracy    0.7660295    0.6905457    0.8363465         1000     1000            0           0    FALSE       Percentile bootstrap   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Available-case comparison uses that reader and the reference. Shared-case comparison requires every selected reading and the reference. Ordinary binary estimates exclude nondiagnostic, missing and unmapped calls. PPA/NPA in comparator mode condition on the reference classification; they do not establish disease status.
#>    Note. Intervals concern the selected fixed readers. Exact binomial intervals assume independent cases. Bootstrap intervals resample whole cases or patient clusters and preserve specimen weighting. Undefined or constant resampling distributions suppress the affected interval; attempted and invalid draw counts are shown. Percentile
#>    bootstrap intervals are exploratory: simulation found undercoverage even with 60 clusters. Rare categories and few clusters can make intervals unavailable.
#> 
#> 
#>  Reader Agreement at the Clinical Cutoff                                                                                                                                                                                                                                                      
#>  ──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Pair                Population          N      Units    Excluded    Both positive    First positive    Second positive    Both negative    Metric                Estimate     CI lower      CI upper     Attempted    Valid    Undefined    Boundary    Constant    Interval status        
#>  ──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    score1 vs score2    All paired cases    168       87          12               53                13                 11               91    observed_agreement    0.8571429     0.7913003    0.9117776         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score2    All paired cases    168       87          12               53                13                 11               91    discordance           0.1428571     0.0882224    0.2086997         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score2    All paired cases    168       87          12               53                13                 11               91    kappa                 0.6989247     0.5591152    0.8192054         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score2    All paired cases    168       87          12               53                13                 11               91    positive_agreement    0.8153846     0.7200000    0.8961151         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score2    All paired cases    168       87          12               53                13                 11               91    negative_agreement    0.8834951     0.8176703    0.9308756         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score2    Near cutoff          55       42         125               16                11                 11               17    observed_agreement    0.6000000     0.4561005    0.7358491         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score2    Near cutoff          55       42         125               16                11                 11               17    discordance           0.4000000     0.2641509    0.5438995         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score2    Near cutoff          55       42         125               16                11                 11               17    kappa                 0.1997354    -0.0830403    0.4648036         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score2    Near cutoff          55       42         125               16                11                 11               17    positive_agreement    0.5925926     0.3998214    0.7407706         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score2    Near cutoff          55       42         125               16                11                 11               17    negative_agreement    0.6071429     0.4284341    0.7540984         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score3    All paired cases    168       90          12               55                 9                 32               72    observed_agreement    0.7559524     0.6829195    0.8292968         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score3    All paired cases    168       90          12               55                 9                 32               72    discordance           0.2440476     0.1707032    0.3170805         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score3    All paired cases    168       90          12               55                 9                 32               72    kappa                 0.5160202     0.3710688    0.6588668         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score3    All paired cases    168       90          12               55                 9                 32               72    positive_agreement    0.7284768     0.6250000    0.8163326         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score3    All paired cases    168       90          12               55                 9                 32               72    negative_agreement    0.7783784     0.6967706    0.8490877         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score3    Near cutoff          72       51         108               18                 9                 25               20    observed_agreement    0.5277778     0.4084507    0.6521890         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score3    Near cutoff          72       51         108               18                 9                 25               20    discordance           0.4722222     0.3478110    0.5915493         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score3    Near cutoff          72       51         108               18                 9                 25               20    kappa                 0.0993377    -0.1295704    0.3204848         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score3    Near cutoff          72       51         108               18                 9                 25               20    positive_agreement    0.5142857     0.3437277    0.6582278         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score1 vs score3    Near cutoff          72       51         108               18                 9                 25               20    negative_agreement    0.5405405     0.3809524    0.6746988         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score2 vs score3    All paired cases    168       87          12               57                 6                 30               75    observed_agreement    0.7857143     0.7159548    0.8494201         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score2 vs score3    All paired cases    168       87          12               57                 6                 30               75    discordance           0.2142857     0.1505799    0.2840452         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score2 vs score3    All paired cases    168       87          12               57                 6                 30               75    kappa                 0.5752212     0.4396015    0.6950894         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score2 vs score3    All paired cases    168       87          12               57                 6                 30               75    positive_agreement    0.7600000     0.6557079    0.8374400         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score2 vs score3    All paired cases    168       87          12               57                 6                 30               75    negative_agreement    0.8064516     0.7291193    0.8677391         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score2 vs score3    Near cutoff          76       52         104               19                 6                 26               25    observed_agreement    0.5789474     0.4624760    0.6933611         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score2 vs score3    Near cutoff          76       52         104               19                 6                 26               25    discordance           0.4210526     0.3066389    0.5375240         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score2 vs score3    Near cutoff          76       52         104               19                 6                 26               25    kappa                 0.2078176     0.0079444    0.4029778         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score2 vs score3    Near cutoff          76       52         104               19                 6                 26               25    positive_agreement    0.5428571     0.3547913    0.6857356         1000     1000            0           0    FALSE       Percentile bootstrap   
#>    score2 vs score3    Near cutoff          76       52         104               19                 6                 26               25    negative_agreement    0.6097561     0.4705423    0.7294118         1000     1000            0           0    FALSE       Percentile bootstrap   
#>  ──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Each reader pair uses both-observed calls. Near-cutoff results are conditional on either member of that pair entering the stated band. Excluded counts are relative to all non-metadata case rows. Positive/negative specific agreement is symmetric agreement, not
#>    sensitivity/specificity.
#>    Note. Intervals concern the selected fixed readers. Exact binomial intervals assume independent cases. Bootstrap intervals resample whole cases or patient clusters and preserve specimen weighting. Undefined or constant resampling distributions suppress the affected interval;
#>    attempted and invalid draw counts are shown. Percentile bootstrap intervals are exploratory: simulation found undercoverage even with 60 clusters. Rare categories and few clusters can make intervals unavailable.
#> 
#> 
#>  Cases with Different Clinical Calls                                                                
#>  ────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Row    Case              Pair                Score1    Score2    Call1       Call2       Near    
#>  ────────────────────────────────────────────────────────────────────────────────────────────────── 
#>     12    Fictional-C012    score1 vs score2    59        42        Positive    Negative    FALSE   
#>     23    Fictional-C023    score1 vs score2    50        48        Positive    Negative    TRUE    
#>     29    Fictional-C029    score1 vs score2    58        48        Positive    Negative    TRUE    
#>     45    Fictional-C045    score1 vs score2    50        49        Positive    Negative    TRUE    
#>     46    Fictional-C046    score1 vs score2    51        44        Positive    Negative    TRUE    
#>     51    Fictional-C051    score1 vs score2    42        50        Negative    Positive    TRUE    
#>     55    Fictional-C055    score1 vs score2    52        45        Positive    Negative    TRUE    
#>     57    Fictional-C057    score1 vs score2    49        52        Negative    Positive    TRUE    
#>     61    Fictional-C061    score1 vs score2    46        53        Negative    Positive    TRUE    
#>     62    Fictional-C062    score1 vs score2    44        54        Negative    Positive    TRUE    
#>     76    Fictional-C076    score1 vs score2    49        53        Negative    Positive    TRUE    
#>     84    Fictional-C084    score1 vs score2    53        27        Positive    Negative    TRUE    
#>     85    Fictional-C085    score1 vs score2    64        49        Positive    Negative    TRUE    
#>     86    Fictional-C086    score1 vs score2    53        42        Positive    Negative    TRUE    
#>     94    Fictional-C094    score1 vs score2    51        48        Positive    Negative    TRUE    
#>     99    Fictional-C099    score1 vs score2    45        55        Negative    Positive    TRUE    
#>    104    Fictional-C104    score1 vs score2    49        66        Negative    Positive    TRUE    
#>    107    Fictional-C107    score1 vs score2    36        50        Negative    Positive    TRUE    
#>    109    Fictional-C109    score1 vs score2    47        63        Negative    Positive    TRUE    
#>    110    Fictional-C110    score1 vs score2    57        48        Positive    Negative    TRUE    
#>    111    Fictional-C111    score1 vs score2    33        50        Negative    Positive    TRUE    
#>    119    Fictional-C119    score1 vs score2    85        42        Positive    Negative    FALSE   
#>    120    Fictional-C120    score1 vs score2    46        53        Negative    Positive    TRUE    
#>    132    Fictional-C132    score1 vs score2    53        46        Positive    Negative    TRUE    
#>     12    Fictional-C012    score1 vs score3    59        46        Positive    Negative    TRUE    
#>     17    Fictional-C017    score1 vs score3    36        51        Negative    Positive    TRUE    
#>     18    Fictional-C018    score1 vs score3    40        64        Negative    Positive    FALSE   
#>     24    Fictional-C024    score1 vs score3    46        65        Negative    Positive    TRUE    
#>     45    Fictional-C045    score1 vs score3    50        38        Positive    Negative    TRUE    
#>     46    Fictional-C046    score1 vs score3    51        45        Positive    Negative    TRUE    
#>     52    Fictional-C052    score1 vs score3    24        55        Negative    Positive    TRUE    
#>     55    Fictional-C055    score1 vs score3    52        34        Positive    Negative    TRUE    
#>     56    Fictional-C056    score1 vs score3    46        64        Negative    Positive    TRUE    
#>     57    Fictional-C057    score1 vs score3    49        54        Negative    Positive    TRUE    
#>     58    Fictional-C058    score1 vs score3    60        45        Positive    Negative    TRUE    
#>     61    Fictional-C061    score1 vs score3    46        63        Negative    Positive    TRUE    
#>     62    Fictional-C062    score1 vs score3    44        61        Negative    Positive    FALSE   
#>     63    Fictional-C063    score1 vs score3    19        53        Negative    Positive    TRUE    
#>     65    Fictional-C065    score1 vs score3    31        52        Negative    Positive    TRUE    
#>     76    Fictional-C076    score1 vs score3    49        61        Negative    Positive    TRUE    
#>     79    Fictional-C079    score1 vs score3    43        60        Negative    Positive    FALSE   
#>     80    Fictional-C080    score1 vs score3    64        49        Positive    Negative    TRUE    
#>     83    Fictional-C083    score1 vs score3    44        52        Negative    Positive    TRUE    
#>     84    Fictional-C084    score1 vs score3    53        36        Positive    Negative    TRUE    
#>     89    Fictional-C089    score1 vs score3    23        54        Negative    Positive    TRUE    
#>     91    Fictional-C091    score1 vs score3    69        45        Positive    Negative    TRUE    
#>     93    Fictional-C093    score1 vs score3    35        54        Negative    Positive    TRUE    
#>     94    Fictional-C094    score1 vs score3    51        35        Positive    Negative    TRUE    
#>     97    Fictional-C097    score1 vs score3    49        55        Negative    Positive    TRUE    
#>     98    Fictional-C098    score1 vs score3    44        61        Negative    Positive    FALSE   
#>  ────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. The list is capped across pairs; all discordant cases contribute to the aggregate
#>    counts. Row identifies the original dataset row. A disagreement is not an error without a
#>    reference.
#> 
#> 
#>  Reference and Target Definition                                                                                                
#>  ────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Setting                     Definition                                                                                       
#>  ────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Reference interpretation    Not specified                                                                                    
#>    Reference description                                                                                                        
#>    Target definition                                                                                                            
#>    Interpretation              Interpretation is not specified; legacy diagnostic labels require a suitable disease standard.   
#>  ────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#> 
# }
```
