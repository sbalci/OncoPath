# Changelog

## OncoPath 1.2.4 (2027-01-01)

- Path Agreement hides conditional limits when bootstrap is off and
  leaves unavailable estimates blank. The reference exclusions table
  appears only when there are exclusions.
- The reader counts now have a key. For panels of four or more readers,
  the consensus table groups readers who gave the same rating.
  Individual ratings are unchanged.
- Swimmer Plot explains follow-up methods below the metrics table. IHC
  Heterogeneity uses shorter headings for limits of agreement. The
  teaching examples reflect these changes.

## OncoPath 1.2.3 (2026-12-30)

### If you use saved analyses or R scripts

No statistic, default or cutoff changed. Re-run saved analyses so that
their tables and messages take the new form. Scripts that read results
may need these changes:

- **Percentages are proportions.** Table columns that held a percentage,
  such as 82.5, now hold 0.825 and show it as a percentage, with the
  number format chosen in jamovi’s settings. This affects Pathology
  Interrater Reliability, Diagnostic Test Meta-Analysis (study results
  and I²), IHC Heterogeneity Analysis (variance share and spatial CV)
  and the waterfall plot (rates with confidence intervals, person-time
  shares, group comparison). Tables that mix percentages with other
  quantities in one column still hold 82.5.
- **Cross-tabulation.** `crosstabTable` in Pathology Interrater
  Reliability has one integer column per category of the second reader,
  named `n_<category>`. The text column `frequencies` is gone.
- **Reader R code.** The *Reader R code* option (`readerCode`) and its
  output are removed, so an R call that names it stops with an error.
  jamovi’s syntax mode shows the same code for the whole analysis.
- **Messages.** Errors, warnings and notes are now jamovi’s own notices
  at the top of the results. The results no longer contain a `notices`,
  `warnings` or (in `waterfall`) `todo2` element to read.
- **Waterfall.** In the group comparison, `orr_ci` and `dcr_ci` are
  split into lower and upper limits (`orr_ci_lower`, `orr_ci_upper`,
  `dcr_ci_lower`, `dcr_ci_upper`).
- **Swimmer plot.** In the advanced metrics table, the text column
  `confidence_interval` is split into two number columns, `ci_lower` and
  `ci_upper`. A limit that was not reached is blank, with a note.

### Tables, notices and number formats

- **Rows stay in place.** In IHC Heterogeneity Analysis, a compartment
  with too few cases keeps its rows, left blank with a footnote that
  gives the reason. The swimmer plot summary lists every response level,
  with 0 where no patient has it. In R, the row names of these tables
  changed, and a script that counts rows may find more of them.
- **Tables show their rows from the start.** In all five analyses, rows
  that follow from your selections or from the levels of a variable are
  there before the calculation ends. A row that cannot be calculated
  stays, blank, with a footnote that gives the reason. A category that
  no reader in a style group used is listed with 0. In R, the affected
  tables can have more rows than before; in Pathology Interrater
  Reliability, the rows of the category table and of the rater
  characteristics table follow the order of the factor levels. Select
  rows by their label, not by position or row name.
- Pathology Interrater Reliability shows no tables or plots until two
  raters are selected. After that it shows only the ones you tick. A
  ticked table that cannot be calculated stays, and a note below it says
  why.
- IHC Heterogeneity Analysis shows a plot whenever its option is on.
  When the data cannot fill it, a notice says why.
- Cautions in Diagnostic Test Meta-Analysis and IHC Heterogeneity
  Analysis are notices or table notes. Explanatory text no longer uses
  amber or red boxes.
- Means, differences, odds ratios and test statistics follow the number
  format chosen in jamovi’s settings.

### Pathology Interrater Reliability

- Choose the readers of a pair, the reader for balanced accuracy, and
  the baseline and comparison readers by dragging them into boxes; their
  names no longer have to be typed. Analyses saved with the old text
  boxes still open, and R calls are written as before.
- The two-rater cross-tabulation is a grid with both readers named, so
  the diagonal can be read at a glance and the counts paste into Word or
  Excel as numbers.
- The reader accuracy and cutoff sections come after the standard
  agreement sections, and section names no longer start with “Step 1”,
  “Step 2”. The metadata rows example is a table in Getting Started.
- Column titles are written out: balanced accuracy, score and call of
  each reader, near cutoff, and kappa vs reference.
- The clustering plots and tables have titles that say how each differs
  from the next.
- Saved files are smaller. Each plot stores only what it draws instead
  of a copy of all ratings.
- Case lists are built faster in datasets with several hundred cases.

### Other analyses

- Number formats that jamovi ignored were removed, so those columns
  follow the format chosen in jamovi’s settings.
- After an input error, all five analyses keep the previous results on
  screen, greyed, below the error message. Before, the results
  disappeared. jamovi still removes tables and plots that depend on the
  setting you changed.
- When Diagnostic Meta-Analysis has too few studies left to run, the
  error message says how many studies were left out and why.
- When a swimmer plot cannot be drawn, the reason appears once, in
  jamovi’s error message.
- Pathology Interrater Reliability no longer stops when a reference
  standard is chosen and no case was rated by every reader.
- Notes from an earlier run no longer stay below a table after the data
  are edited, in Pathology Interrater Reliability and Swimmer Plot.

## OncoPath 1.2.2 (2026-12-27)

- Synchronized package and jamovi module release metadata to version
  `1.2.2` (`2026-12-27`) across the ClinicoPath module suite. No changes
  to analysis methods, defaults, or clinical cutoffs since `1.2.0`.

## OncoPath 1.2.1 (2026-12-27)

- Updated package and jamovi module release metadata and release date to
  version `1.2.1` (`2026-12-27`). No changes to analysis behavior since
  `1.2.0`.

## OncoPath 1.2.0 (2026-12-23)

### Recalculating results after the release review

Recalculate saved analyses before reporting estimates. This revision
keeps the existing defaults and clinical cutoffs.

- **Reader agreement.** Numeric identifiers retain their precision when
  matching modalities and resampling clusters. Cutoff tables distinguish
  scores that display alike but fall on opposite sides of the boundary.
  The clinical summary describes the observed agreement and uncertainty
  around a negative kappa. The style-group threshold uses disagreement
  between cross-group reader pairs. Missing transition labels now prompt
  for a selection. Generated R syntax quotes variable names.
- **Diagnostic meta-analysis.** The Deeks table and funnel withhold the
  test when residual variation vanishes. Moderator names follow the
  fitted contrasts. Near-integer counts agree with displayed totals,
  neutral likelihood ratios have consistent interpretations, and study
  labels stay separate from pooled estimates.
- **IHC heterogeneity.** Spatial summaries distinguish all cases from
  those with a defined CV. Exact inverse ranks and constant differences
  no longer imply that an unavailable interval was estimated. Adjusted
  confidence levels retain precision near 100%. The limits furthest from
  zero are identified by that criterion.
- **Treatment response.** In columns interpreted per visit, baseline or
  untimed categories no longer supply the best response when timed
  post-baseline categories are absent. A genuine patient-level override
  remains available.
- **Swimmer plots.** Raw times in coded factors use the stored numeric
  values. A warning identifies labels that differ from those values.
  Swimmer and waterfall inputs now handle explicit missing factor
  levels.
- Updated Turkish output, refreshed guided workbooks and added
  regression tests for all five analyses.

### Additional release checks, 2026-12-26

Re-run saved analyses after updating, especially multi-reader panels,
analyses with missing or excluded observations, and comparisons of
ordinal IHC scores. Earlier saved workbooks can retain results computed
by the previous version.

- **Reader agreement** waits for a case ID when metadata rows are
  enabled. A reader’s use of categories is described relative to peers
  without diagnosing error or recommending training. Pairwise results
  retain separate rows even when reader names contain “vs”. The overview
  names the method actually used. Summaries count contributing ratings,
  and inactive references are distinguished from missing observations.

- **Treatment response** keeps supplied responders in the response count
  when onset is unknown and withholds the cohort time-in-response rate
  in that case. Small positive times and confidence limits remain
  visible. Both all-patient ORR and DCR rows now explain exclusions.
  **Swimmer Plot** labels the subset with evaluable response and
  translates the ORR and DCR confidence intervals.

- **Diagnostic meta-analysis** omits missing factor levels from
  moderator models and explains why reciprocal corrections can move
  estimates in either direction. **IHC heterogeneity** reports skipped
  comparisons in the methods text. Both analyses show instructions when
  opened without assignments in R.

- **Teaching examples** now demonstrate peer comparisons, regional
  reporting and denominator checks. Archive validation checks the
  embedded ggswim commit against the source pin.

- **Pathology Interrater Reliability** now uses pairable ratings for
  Krippendorff’s alpha on complete panels of three or more readers. For
  the 12-reader example, nominal alpha changes from 0.54942 to 0.54985.
  A constant panel has undefined alpha. Agreement calculations preserve
  case, whitespace and category order. Duplicate reader selections are
  rejected. An explicit missing factor level in R counts as missing,
  while the text label `"NA"` remains a category.

- **Consensus and reference comparisons** leave a tied overall mode
  unresolved. The interpretation distinguishes a comparator from a
  disease reference and accounts for additional reader categories. The
  overview updates when weights change. Switching back from long-format
  ratings restores categorical selection.

- **Diagnostic Test Meta-Analysis** clears previous estimates, notes,
  summaries and plots before validating an edit. Warnings about sparse
  moderator groups now follow the fitted model’s contrasts, including a
  user-specified reference.

- **IHC Heterogeneity** omits tests comparing compartment means and
  coefficients of variation when scores appear ordinal or coarsely
  grouped. Descriptions of overlap and variability refer only to groups
  with estimable values.

- **Treatment Response** excludes patients with invalid negative
  measurements when deciding how to apply supplied categories to other
  patients. The output explains the baseline, shrinkage, progression and
  censoring rules. A single burden value cannot establish a lesion-level
  RECIST response. The plot uses explicit bar positions for the optional
  response labels. Previously these could disappear from jamovi plots
  even when the option was selected.

- **Swimmer Plot** preserves short durations in tables, labels and
  reports. A day displayed in years now reads 0.00274 instead of zero.

- **Data Library** includes seven revised workbooks with 13 saved
  analyses. Each starts with an exercise and a result to check. The raw
  waterfall workbook and the R dataset have different measurements and
  yield 12/15 and 11/15 responders respectively. Use one dataset
  throughout a comparison.

### Pre-submission review, 2026-12-23

The earlier review compared selected examples with mada, metafor, irr,
irrCAC, vcd, psych, lme4, survival and binom.test. The additional checks
above cover cases where agreement between two implementations can
conceal a shared error.

- **Pathology Interrater Reliability (`pathagreement`).**
  - Ordered rater columns whose categories differ only because a rater
    never used one (for example one pathologist never called “Absent”)
    are now placed on one shared ordinal scale. Before, the weighted
    kappa, ordinal Krippendorff’s alpha, Gwet’s AC2 and ICC all fell
    back to their nominal forms, and the message wrongly blamed
    unordered text categories. On the bundled IHC data the kappa moves
    from 0.377 (unweighted) to 0.604 (quadratic-weighted), the value vcd
    gives. Raters whose category orders truly conflict still fall back,
    with a message naming the conflict and saying that ICC is not
    calculated. Integer-coded grades (IHC 0/1/2/3 as an Ordinal column)
    are ordered by their values, so a rater who used only 0 and 3 is
    merged too. When every rating column is ordered, the declared orders
    also govern Krippendorff’s alpha: a rater whose numeric levels were
    reordered against the others now gives nominal alpha, as the message
    says (ordinal alpha was computed from the numeric codes beside a
    message saying nominal). The ordinal clinical-cutoff reader workflow
    uses the same shared scale.
  - Weighted kappa is labelled by the weights actually applied
    (“Weighted Kappa (linear weights)”, “… (quadratic weights)”) in
    tables, plots, the heatmap legend, the stability table and the
    copy-ready text, with a note on the weights; it used to be called
    “Cohen’s Kappa” everywhere.
  - The summary sentences state which cases a percentage is based on
    (“of the 34 cases rated by every rater”), and the overview notes
    when the primary method used more cases than the Cases column.
  - Heatmap: fixed colour limits and a grey diagonal, so the
    self-agreement cells no longer anchor the colour scale; a rater pair
    with no shared case is labelled “n/a”. Partial-only data show an
    empty Complete Agreement cell with a footnote instead of `NaN`.
  - When weighted kappa falls back to unweighted kappa, the reason is a
    table footnote that fits the data (unordered ratings, or ordered
    scales that cannot be combined). It used to be appended to the
    interpretation cell, always citing an inconsistent ordered scale,
    and the copy-ready sentence repeated it mid-sentence (“was moderate.
    note: …”).
  - The copy-ready report of one rater pair among three or more raters
    names the pair from the analysis itself. It used to read the pair
    out of the translated method label, so in Turkish it described all
    raters while quoting one pair’s estimate.
  - The diagnostic-style heatmaps label each row with its case (the Case
    ID, or “Case ”); the axis used to show the row’s position after
    clustering, so “Case 7” was not case 7.
- **IHC Heterogeneity Analysis (`ihcheterogeneity`).**
  - With two or more regions, the report names every region (or pair)
    whose lower 95% correlation limit is below the threshold although
    the point estimate meets it. This caveat, listed in 1.1.8, never
    appeared because it read an interval that only exists for one
    region.
  - A difference that changes with the level and whose 90% interval lies
    beyond the margin at the low end, the high end or both ends of the
    observed range (after the three-slope guard) is now described as
    such, and the verdict reads “Agreement not confirmed, the difference
    changes with the level” instead of “Agreement thresholds met, not
    confirmed”. A slope alone is still never graded material. It
    replaces only the “thresholds met” verdicts; a moderate or
    inadequate grade stays as it is and the difference is reported in a
    warning. An end counts as beyond the margin only if it stays beyond,
    with the slope still shown, whichever single case is left out: on
    skewed Ki-67 data with 10 to 20 cases and no true level-dependence,
    one or two high-value cases made it fire in 3 to 5.5% of simulated
    datasets, now 1 to 1.5% (up to 4% when one measurement is far
    noisier than the other). A strong level effect (slope 0.75) is still
    found in 83% of datasets with 15 cases and in all with 30.
  - The narrative lists every comparison that was not ruled out, not
    only the largest, and describes in full every one that lies beyond
    the margin at an end of the range.
  - Numbers printed next to a threshold, band edge or margin get the
    decimals needed to stay on the correct side (a lower limit of 0.8996
    used to print as 0.900 “below the 0.9 threshold”): percentage
    confidence limits beside the margin (an upper limit of 5.04% printed
    as 5.0% beside “inconclusive at the 5% margin”), correlations and
    their limits beside the threshold, the ICC beside its band edges,
    and the threshold itself in the summary (0.825 printed as 0.82).
  - The plain-language summary shows the ICC, correlations and CVs with
    the precision of the tables, so a value rounded to a band edge (ICC
    0.897 shown as 0.90) no longer looks contradictory.
  - For ordinal or binned scores, the Methods text no longer describes
    margin rules that were not applied.
- **Swimmer Plot (`swimmerplot`).**
  - A patient whose only row is excluded (for example an ongoing line
    with a blank end time) is now named in the notice and in the
    copy-ready text as left out of every count and denominator (“start
    and end times missing or invalid”, which includes an end before the
    start). The notice used to say the patient’s rates came from
    “remaining rows” that did not exist.
  - The copy-ready text always says that response categories were taken
    as recorded and that confirmation was not assessed; the follow-up
    interval uses the same precision as its estimate; milestone time
    ranges keep two decimals.
- **Treatment Response (`waterfall`).**
  - The “Repeated visit times” notice now names one-row-per-lesion data
    as the likely cause (each patient would be categorized from one
    lesion’s extreme value) and is a strong warning when more than half
    of the patients repeat a visit time. The “Several rows per patient”
    notice says the same for lesion rows without a time variable.
  - Sort by Patient ID draws the IDs under the bars, in natural order
    (PT2 before PT10); numeric IDs are ordered by value.
  - The naive median duration of response is blank, with the reason,
    when the only responder has no assessment after the response; it
    showed 0, as if the response had ended at once (the earlier fix
    below applied only from two responders up).
  - Help texts keep to “thresholds adapted from RECIST v1.1”: no RECIST
    heading over the thresholds, an accurate description of when RECIST
    requires confirmation, and “exploratory description of treatment
    activity” instead of “drug efficacy evaluation”.
- **Diagnostic Test Meta-Analysis (`diagnosticmeta`).**
  - A pooled DOR below 1 raises a notice and a table note asking to
    check the TP/FP/FN/TN column assignment: a strong warning that the
    test performs worse than chance when the whole DOR interval is below
    1, otherwise a warning that the test was not shown to discriminate.
  - Meta-regression names any covariate level with fewer than 3 studies.
    When that level is the reference, the note says every coefficient is
    compared with it; for an ordered covariate, that every
    polynomial-contrast coefficient uses it.
- **Turkish translations.** The pathagreement copy-ready report is
  translated whole: headings, sentences, the agreement bands and method
  names spliced into them (it used to read “…was orta” inside English
  text), and its statistics (“%95 GA”). Its confidence intervals read
  “0.150 to 0.660” instead of “0.150-0.660”, which was ambiguous with a
  negative lower limit. Krippendorff’s alpha method labels are
  translated, and “Alfasu” is corrected to “Alfası”. The messages about
  Krippendorff’s alpha on a scale the categories cannot support name the
  scale as a translated word (“Krippendorff’s alpha for interval data
  …”); it was the English option value, so a Turkish message read
  “Interval Krippendorff alfası”. The new and reworded messages are
  translated. Ten older Turkish messages (nine in IHC Heterogeneity, one
  each in Treatment Response and Swimmer Plot) placed their numbers in
  the wrong positions, for example a fitted difference where its level
  belongs; they now use positional markers and were checked by
  formatting them with test values. The Turkish catalog is now complete:
  the 942 strings that still showed in English (most of them in
  Pathology Interrater Reliability, plus option labels, help panels and
  dataset descriptions across the module) are translated, with “reader”
  rendered as “değerlendirici” and “pooled” as “birleştirilmiş” as
  elsewhere in the module. The Pathology Interrater Reliability
  metadata-rows guide named a checkbox, “Use metadata rows”, that the
  panel does not have; it now names the real one, “Metadata rows in the
  dataset”.
- **Documentation.** Option descriptions, vignettes and the waterfall
  guide were checked against the code and corrected (ICC requirements in
  pathagreement, the ICC(2,1) vs ICC(3,1) explanation in
  ihcheterogeneity, per-visit percentage input in waterfall, Deeks’ test
  described as a test of funnel asymmetry, UI labels and menu paths).
  Every R example in the README and vignettes was run.

### Interface and reliability improvements

- **Top-level variable selection.** All five analyses place their
  variable selector first in the options panel with consistent Title
  Case section headings and variable boxes.
- **Diagnostic Test Meta-Analysis.** Bivariate model failures now report
  solely through the error notice panel rather than duplicating the
  failure message as a table footnote.
- **Pathology Interrater Reliability.** Refined reader-workflow error
  handling and corrected the accented spelling of Cramér’s V in table
  notes.
- **Ribbon icon.** Declared the `OncoPath` ribbon icon in
  `jamovi/0000.yaml` and removed the duplicate icon file.
- **Pathology Interrater Reliability, reader workflows.** Messages,
  settings labels and interval statuses are translated (Turkish added).
  A nondiagnostic label that matches no level of the reader columns now
  stops the analysis and lists the levels; before, a typo left the
  nondiagnostic level in the ordinal scale without a message. Reader and
  reference labels stay typed text because they apply to several reader
  columns or to an optional reference; a label that matches nothing is
  rejected with the available levels listed.
- **Pathology Interrater Reliability, heatmap.** The colour list offers
  “jamovi (follow global)”, which draws the gradient in the palette
  chosen in jamovi’s settings. Viridis stays the default.
- **Swimmer Plot.** The instruction panel is hidden once the plot is
  drawn and returns when a variable is missing or the data fail
  validation.

### Pre-release critical review fixes (re-run affected saved analyses)

- **Pathology Interrater Reliability (`pathagreement`).**
  - Fixed a crash in the combined dendrogram/heatmap when clustering 5
    to 9 cases.
  - Fixed a `categoryTable` crash when the reference standard had
    exactly one non-missing case in a category not used by the raters.
  - `ordinal_cutoff` with `useMetadataRows = TRUE` now strips
    metadata-only factor levels while preserving the declared clinical
    category order.
  - `numeric_cutoff` with nondiagnostic tracking now rejects
    non-numeric/non-finite nondiagnostic codes instead of silently
    ignoring them.
  - Eliminated blank `NA` ghost rows on partial-only data
    (`n_cases == 0`) and clearly labeled sparse rater pairs with fewer
    than 2 overlapping cases.
  - Added `multiraterMethod`, `krippMethod`, `wght`, and `exct` to
    `stabilityTable` `clearWith` and `referenceType` to
    `referenceComparison` `clearWith`.
  - Nominal case clustering now uses Ward-exact proportion-disagreement
    distances instead of Euclidean distances on arbitrary integer codes,
    and the `pheatmap` colorbar uses discrete category breaks and
    labels.
  - Comparator mode (`referenceType = "consensus"` / `"method"`) now
    consistently labels `Kappa vs Comparator`, `Concordance Level`,
    `Mean PPA and NPA`, and confusion-matrix axes.
  - Krippendorff’s alpha now validates non-negative values for ratio
    scales, reports the exact requested scale when downgrading unordered
    text factors, and suppresses redundant notice re-rendering inside
    bootstrap/jackknife loops.
  - Added unweighted-kappa clarification notes on secondary tables,
    pairwise caveat in `clinicalSummary`, UI enable guards for
    long-format/binary controls, `continuous` suggestion on `rating`,
    [`suppressWarnings()`](https://rdrr.io/r/base/warning.html) around
    [`vcd::Kappa()`](https://rdrr.io/pkg/vcd/man/Kappa.html), `-1e-12`
    tolerance on negative ICC labeling, and legible Group 2 / heatmap
    legend placement.
- **Treatment Response (`waterfall`).**
  - Excluded `NE`/`Unknown` visits carrying partial numeric measurements
    from nadir tracking, best-bar selection, DoR censoring, and
    person-time across all datasets.
  - Resolved duplicate-timestamp numeric progression ties consistently
    in favor of PD.
  - Capped the percentage-mode progression nadir at baseline (100%),
    updated the non-zero `time = 0` warning text, and rejected duplicate
    `time = 0` rows in percentage mode.
  - Blanked naive DoR when no responder has post-response follow-up
    (instead of printing `0.0`).
  - Displayed `timeUnitLabel` in `responseDurationTable` and
    `personTimeTable`, included pre-excluded patients in the waterfall
    plot caption, switched `survfit` CI lookup to version-safe matching,
    added `responseCategoryVar` to `guidedAnalysis`/`todo`/`todo2`
    `clearWith`, scaled ongoing-arrow lengths to the y-range, moved
    combined-plot captions below annotation tracks, and aligned UI label
    wording with `waterfall.u.yaml`.
- **Swimmer Plot (`swimmerplot`).**
  - Added explicit `na.value` to `viridis`, `monochrome`, `contrast`,
    and `jamovi` palettes so missing-response lanes stay visible (never
    invisible or bright red).
  - Updated zero-censoring and observed-duration wording in tables and
    copy-ready text so all-event cohorts report “median observed time to
    event” rather than claiming potential study follow-up is
    identifiable.
  - Fixed Fisher’s exact test non-finite odds-ratio upper bounds to
    print `Inf` instead of `NR`.
  - Scoped duplicate milestone checks to active slots
    (`<= maxMilestones`) and skipped duplicate variables to prevent
    double-counting.
  - Fixed `interpretation` person-time text to report mean person-time
    per patient (consistent with gapped intervals), fixed the
    `censor_status` tibble warning and `missing_endpoint` method,
    filtered non-finite milestone values, checked
    `length(unique(num)) == 1` for single-value censoring columns,
    flagged same-end-time event/censoring conflicts (`>=`), sorted
    `personTimeTable` in clinical order, gated person-time in
    `copyReadyReport` on `personTimeAnalysis`, supported `POSIXlt` in
    `is_date_scale`, stripped blank strings before date-type detection,
    expanded the `Event Markers` section by default, improved
    `ggswim_dark` contrast, harmonized `exportSummary` rounding, and
    aligned UI label wording.
- **IHC Heterogeneity Analysis (`ihcheterogeneity`).**
  - Fixed exact-linear and stuck-constant proportional bias detection so
    deterministic slope errors cannot silently pass as “ruled out” or
    “Agreement thresholds met”; exact-linear rows report the slope with
    a blank p-value and explanatory note.
  - Fixed ordinal/binned narrative contradictions in Clinical
    Interpretation, Report Sentences, and `samplingbiastable`.
  - Distinguished exact-proportional Fieller `NA` intervals from
    near-zero comparison means and suppressed misleading “more cases”
    advice when no interval exists.
  - Matched Bonferroni materiality CIs in `.inconclusiveSentence()` when
    90% CIs lie outside the margin, and calibrated `cv_floor` on
    rare-positivity (\>=95% zero) cohorts using positive values’
    quantile.
  - Guarded Brown-Forsythe against zero within-compartment variance
    (`F ~ 1e32` explosion), removed double HTML escaping in
    `samplesizetable` notes, fixed inter-regional consistency (quoted
    slash-name skipped pairs, `k = 2` CIs and `k >= 3` ranges in
    reports, `point_below` pairs, comparator names, and unestimable row
    display), switched spatial compartment means to case-weighted means,
    added missing `clearWith` entries, and added Bland & Altman (1995)
    to the methodology panel references.
- **Diagnostic Test Meta-Analysis (`diagnosticmeta`).**
  - Switched meta-regression from unmodified Knapp-Hartung
    (`test = "knha"`) to modified Knapp-Hartung (`test = "adhoc"`),
    preventing anticonservative SE shrinkage below fixed-effect SEs when
    residual heterogeneity $`Q_E < k - p`$ (values on the bundled
    `diagnosticmeta_test_categorical` example are unchanged because
    $`s^2 > 1`$).
  - Scoped the prediction-interval low-variance note strictly to the
    wide margin(s) with `tau^2` smaller than pooled-mean variance.
  - Fixed detached LR CI notes for reversed/neutral likelihood ratios,
    aligned zero-margin continuity-correction caveats across Pooled Test
    Performance, Clinical Decision Metrics, clipboard text (plus
    fixed-effects disclosure), and `< 90%` pooled accuracy.
  - Clarified Holling PHM random-effects APMLE independence and global
    FPR `[0, 1]` AUC extrapolation (removed unused `confidence_level`
    from `hsrocresults` `clearWith`), resolved three contradictory
    static HTML statements, added an always-on plug-in no-uncertainty
    note to `predictiveValues`, attached `zero_cell_warning` only after
    bivariate fit succeeds, expanded `likelihoodRatioGuide` from 6 to 12
    bands (adding minimal, uninformative, and reversed entries),
    corrected the `vc` estimator description, and deduplicated a
    repeated sentence in the bivariate `scope` note.
- **Documentation and translations.** Updated `README.Rmd`/`README.md`,
  `CITATION.cff`, all five comprehensive vignettes, feature reference
  documents, and Turkish translations (`tr.po`/`tr.json`).

## OncoPath 1.1.8 (2026-12-01)

### Analysis corrections

- **Pathology Interrater Reliability.** Reader workflows populate result
  rows when jamovi initializes the analysis before case data arrive. The
  reference must use a separate column from the ratings being evaluated.
- **IHC Heterogeneity.** Pooled biopsy bias and compartment bias against
  a reference use cases with the full selected set of regions. Mean
  Spearman correlations across several comparisons are descriptive.
  Individual pair intervals remain available. Materiality of a constant
  offset requires a bounded ratio interval. Invalid edits clear prior
  output, and all region pairs remain distinct when column names contain
  slash separators.
- **Diagnostic Test Meta-Analysis.** Likelihood-ratio direction and
  false-positive denominators are described correctly. Choose distinct
  input columns for the four cells. A failed random-effects
  heterogeneity fit leaves I² unavailable. Deeks’ assessment stays
  descriptive below ten studies, and the explanation of SROC AUC and the
  diagnostic odds ratio states their scope.
- **Treatment Response.** Supplied visit-level categories take
  precedence over inferred categories. Among conflicting categories at
  the same timestamp, progression takes precedence. Subsequent
  observations after progression cannot determine best response.
  Progression cutoffs retain exact patient identity.
- **Swimmer Plot.** Status at the latest recorded episode determines
  eligibility for reverse Kaplan–Meier follow-up and status arrows. A
  missing status at that time leaves the endpoint unknown unless another
  row at the same endpoint supplies a status.

### Learning materials

- Updated the five analysis guides and the README.
- The seven synthetic Data Library workbooks have guided setups for
  timelines, treatment response, diagnostic pooling, regional IHC
  sampling, and interrater agreement.
- Re-run analyses created with an earlier version if they use the
  affected options.

## OncoPath 1.1.7 (2026-11-30)

A second, independent pre-submission review re-checked every displayed
statistic in all five analyses against independent implementations
(`mada`, `metafor`, `irr`, `irrCAC`, `vcd`, `psych`, `survival`,
`binom.test`, `fisher.test` and hand computation). No headline estimate
was wrong. The fixes below correct a missing p-value, three results that
depended on data coding, and several statements that said more, or less,
than the numbers support. **Re-run saved analyses that use the affected
options.**

### Statistical and Clinical Fixes

#### Pathology Interrater Reliability (`pathagreement`)

- **Rater clustering, agreement trend, consensus and case-difficulty
  tables failed in jamovi.** jamovi runs an analysis’s setup step with
  the data columns but no rows. Rows that depend on cases or style
  groups were created only in that step, so in the jamovi app, turning
  on rater clustering stopped with
  `Table$setRow(): rowKey 'A' not found`, and the trend table with
  `rowKey 'Cases 1-16' not found`. The same analysis run from R did not
  show the problem. These rows are now rebuilt when the analysis runs.
  Found by running the analysis in the jamovi client.
- “Individual Rater Frequencies” appeared as an empty table on every
  run. It now appears only when “Frequency tables for each rater” is
  ticked.
- Within-group agreement for a single-member style group shows a blank
  cell with a footnote, not `NaN`.
- **Agreement-trend p-value.** The trend table printed the literal text
  `{p_str}` in place of the Spearman p-value. It now prints the p-value.
- **Style-group discordant cases no longer depend on how categories are
  spelled.** When raters within a style group split evenly, the group’s
  modal call was taken as the alphabetically first label, so renaming a
  category changed which cases were listed (33 vs 18 cases on the
  bundled example). A group with a tied mode now counts as disagreeing
  with another group only when the two groups have no modal call in
  common, and it is displayed as `tied (A / B)`.
- **Ordinal Krippendorff’s alpha requires a real order.** On unordered
  text categories it used alphabetical level order (0.035 where the
  true-order value was 0.552). Without ordered factors or increasing
  numeric codes it now reports nominal alpha and says why, as weighted
  kappa, AC2 and ICC already did.
- The stability table states that its resampling uses complete cases,
  while the primary Krippendorff’s alpha also uses partially rated
  cases. This explains why the two values differ.
- Gwet’s AC1/AC2 and PABAK interpretation bands now place the boundary
  values (0.20, 0.40, 0.60, 0.80) in the same band as kappa.
- Selecting only one rater shows the setup guidance instead of a red
  error.

#### Treatment Response (`waterfall`)

- **NE visits no longer extend duration of response or follow-up.** A
  visit with an NE/unknown category and no measurement was used as the
  censoring time, which lengthened duration of response and person-time
  (median DoR 12 against a correct 9 in the reproducer). Censoring now
  uses the last adequate assessment, as the table note already stated.
- The CR footnote says that a RECIST complete response with nodal target
  lesions appears here as PR. The DoR note says that deaths without
  progression are censored, because there is no death input.

#### Diagnostic Test Meta-Analysis (`diagnosticmeta`)

- When most studies report no false negatives (or no false positives),
  the predictive-values table now notes that the corresponding NPV (or
  PPV) is set by the continuity correction. The summary also no longer
  turns that sensitivity (or specificity) into “out of 100” counts.
- The predictive-values table keeps its prevalence column when results
  are cleared.
- The proportional-hazards SROC non-convergence notice no longer advises
  reducing heterogeneity when there is none.

#### IHC Heterogeneity Analysis (`ihcheterogeneity`)

- With two or more regions, the clinical assessment and the report
  sentence now say when the lower 95% limit of the mean correlation
  falls below the threshold that the point estimate meets. The
  single-region text already said this.
- An exact linear relation between a region and the reference (for
  example a region stored as a formula of the reference) no longer
  prints zero-width proportional-bias confidence intervals.
- The reproducibility table states that the ICCs treat the reference and
  every region as `k` interchangeable measurements. With several
  regions, they mostly describe agreement among the regions.

#### Swimmer Plot (`swimmerplot`)

- The “Rows excluded” notice no longer reports a non-existent response
  or status value `()` when the excluded rows carry none. It now names
  event markers lost with excluded rows.
- The response legend has its title again.

### Documentation and Translation

- Rewrote the jamovi library descriptions of Swimmer Plot, Diagnostic
  Test Meta-Analysis and Pathology Interrater Reliability to state what
  each analysis computes.
- Added Turkish translations for all new and reworded messages.
- New regression tests
  (`tests/testthat/test-oncopath-release-20261130.R`). Each one fails on
  1.1.6.

## OncoPath 1.1.6 (2026-11-29)

This release adds the **`pathagreement`** analysis (Pathology Interrater
Reliability), ships two new bundled example datasets and a comprehensive
vignette for it, and resolves logical, mathematical, statistical, and
clinical-reporting defects found during a full pre-release audit across
all five analyses. **Re-run saved analyses before relying on stored
results.**

### New Analysis and Example Datasets

- **`pathagreement` (Pathology Interrater Reliability)** joins OncoPath
  under **OncoPath -\> Agreement**: supports Cohen’s (unweighted,
  linear, and quadratic weighted), Fleiss’, and Conger’s kappa;
  Krippendorff’s alpha (allowing partial ratings); Gwet’s AC1/AC2;
  PABAK; consensus scoring; Usubutun diagnostic style clustering; and
  independent-reader clinical-cutoff workflows (wide binary,
  ordinal-cutoff, and numeric-cutoff modes, near-cutoff discordance,
  nondiagnostic call tracking, long-format paired-modality contrasts,
  and patient-cluster bootstrap intervals).
- Added two synthetic example datasets (`pathagreement_clustering` and
  `ihc_reader_reproducibility`, in `.rda`, `.csv`, and jamovi `.omv`
  formats) and a new comprehensive vignette
  (`vignettes/pathagreement-comprehensive.Rmd`).

### Statistical, Mathematical, and Clinical Fixes

#### Pathology Interrater Reliability (`pathagreement`)

- **Preserved declared ordinal scales when intermediate levels are
  unobserved.** Weighted Cohen’s kappa
  ([`vcd::Kappa`](https://rdrr.io/pkg/vcd/man/Kappa.html)), Gwet’s AC2,
  PABAK, and Euclidean style distances now keep the full declared
  ordered category set rather than collapsing unobserved intermediate
  grades (for example an unused `1+` category in a `0/1+/2+/3+` scale).
- **Safer Fleiss’/Conger’s intervals, bootstrap, and Krippendorff
  reporting.** Fleiss’/Conger’s confidence intervals use `t` critical
  values (`df = n - 1`) with an explicit SE footnote; BCa bootstrap
  checks denominator positivity and half-tie continuity; Krippendorff
  `interval`/`ratio` downgrades to `ordinal` for factor inputs before
  level-order checks and reports the actual measurement level
  consistently across tables; `stabilityTable` honors selected
  weighting, Conger’s kappa, and Krippendorff’s alpha.
- **Degenerate-data, clustering, trend, and category-table fixes.**
  Constant complete-case ratings no longer crash Fleiss/Gwet; clustering
  tables clear rows before repopulation so live option changes never
  duplicate rows; Usubutun combined dendrogram/heatmap aligns the
  rotated case dendrogram cleanly and uses neutral group labels
  (`Group 1`, …) instead of hardcoded colors; agreement trend analysis
  excludes missing sequence values with a notice and correlates against
  actual sequence values; category-specific agreement retains
  gold-standard-only categories without producing `NaN` PPV; global-mode
  tie-breaking applies only under simple majority when a true plurality
  tie exists.
- **Independent-reader workflow hardening.** Prevented 32-bit integer
  overflow in 2x2 agreement metrics at large sample sizes (n \>=
  46,341); fixed `modifyList` partial matching when `modality` is unset;
  fixed IEEE 754 edge cases in exact `.x5` half-up rounding,
  `nearCutoffWidth` inclusion, and numeric nondiagnostic label matching;
  isolated long-format modality comparisons from unselected third
  modalities; excluded ineligible clusters prior to cluster bootstrap in
  `readerObservedAgreement`; eliminated blank `NA` placeholder rows in
  pending/no-reference states; hid wide-only reader tables in long
  format and hid `pathReferenceDefinition` in default no-reference mode;
  removed redundant `.u.yaml` ComboBox option overrides.
- Removed an unreachable rater-count check from PABAK, saved trend
  sequence order for plot resize/export/reopen, fixed quadratic-weight
  formula truncation, unified banner styling, and aligned option labels
  with OncoPath conventions.

#### IHC Heterogeneity Analysis (`ihcheterogeneity`)

- **Consistent two-sided materiality (minimal-effect) testing.** Showing
  bias beyond `bias_margin` now uses a two-sided Bonferroni-adjusted CI
  (`1 - 0.05 / m`, 95% for one comparison and 98.3% for three) and
  matching two-sided sign-test threshold, keeping family-wise Type I
  error at or below 5% and aligning the judgment with the reported 95%
  CI and p-value (TOST equivalence remains at 90% CI).
- **Degenerate ICC and correlation guards.** Near-zero between-case mean
  square (`msr`) and zero-width or inverted ICC intervals now yield `NA`
  bounds with an explicit instability note rather than spurious
  zero-width CIs; exact Spearman r = -1 is properly counted as shown
  below threshold without printing `"95% CI NA to NA"`.
- **Ordinal detection, Krouwer slope, and note escaping.** Pooled
  ordinal detection ignores all-NA columns and no longer misclassifies
  small-n continuous H-scores as ordinal; Krouwer proportional-bias
  slopes run down to 2 distinct values; ordinal mode suppresses CV
  grading across tables, plots, and summaries; table notes neutralize
  special characters cleanly without raw HTML entity leakage (`&lt;`);
  added `BlandAltman1995` and `Krouwer2008` references.

#### Diagnostic Test Meta-Analysis (`diagnosticmeta`)

- **Identical-DOR, convergence, and state-clearing guards.** Deeks’ test
  and funnel plot handle identical diagnostic odds ratios across studies
  without crashing;
  [`metafor::rma()`](https://wviechtb.github.io/metafor/reference/rma.uni.html)
  retries with damped Fisher scoring and falls back to closed-form
  Cochran’s Q/df/p with a warning notice if convergence fails; clearing
  computed results preserves the `prevalence` column; `asSource()`
  produces valid `list(...)` syntax; SROC plot notes explain when the
  summary curve is unavailable; blank covariate strings are treated as
  `NA`.

#### Treatment Response (`waterfall`)

- **Longitudinal visit window, category override, and reserved ID
  fixes.** Pre-baseline visits (`t < 0`) are excluded from follow-up end
  time and response derivation; per-visit response categories override
  numeric `-30%` for TTR and DoR calculations; reserved patient
  identifiers such as `"df"` or `"labels"` no longer cause plotting
  failures; `-100%` classification applies floating-point tolerance
  (`RECIST_TOL`).

#### Swimmer Plot (`swimmerplot`)

- **Censoring, missing-ID, datetime, and multi-episode fixes.** Reverse
  Kaplan-Meier median follow-up excludes `NA` and non-binary censoring
  codes instead of treating them as terminal events; blank `patientID`
  values are treated as missing; relative datetime mode preserves
  `no_anchor_both` when start and end dates are missing; multi-episode
  milestone and sort-variable ordering follows chronological start time
  and surfaces explicit notices for censoring conflicts and
  carry-forward; stale table notes and advanced metrics clear cleanly on
  re-run.

### Documentation and Dependencies

- Updated all vignettes, `README.md`, `DESCRIPTION`, `jamovi/0000.yaml`,
  `CITATION.cff`, `_pkgdown.yml`, and Turkish translations
  (`jamovi/i18n/tr.po`).
- Added explicit `@importFrom` declarations in `R/zzz_imports.R` for
  R6-scoped `pathagreement` dependencies (`cluster`, `ggdendro`,
  `gridExtra`, `irrCAC`, `kappaSize`, `pheatmap`, `vcd`, `viridisLite`),
  removed unused `stringr`, `glue`, `htmlTable`, `scales`, and `ICC`
  references, and verified `R CMD check` with 0 errors, 0 warnings, and
  0 notes.

## OncoPath 1.1.4 (2026-11-08)

### Correct patient identity in treatment-response analyses

- Fixed an internal-column collision in waterfall and spider analyses. A
  patient-ID column named `response` could silently collapse unrelated
  patients and corrupt counts and confidence intervals. Source columns
  now remain separate from calculated fields throughout response, group,
  duration, annotation, plot and exported-category processing. The
  repair also covers time, measurement and optional columns whose names
  coincide with internal fields.
- Added regression coverage for raw and percentage input, all
  selected-column roles, conflicting internal names, row reordering,
  repeated visits, missing measurements and filtered rows.
- Re-run saved analyses before using their results. The repair changes
  results affected by column collisions; statistical methods, response
  thresholds and defaults are unchanged.

### Interpretation and release documentation

- Diagnostic sensitivity/specificity p-values are described as tests of
  50% for the individual margin, without equating that null with overall
  chance discrimination.
- Fixed-effect guidance no longer claims its confidence intervals are
  always narrower than random-effects intervals. A non-significant
  heterogeneity test does not justify the common-effect assumption; REML
  remains the default.
- Updated the corresponding Turkish translations and removed the IHC
  source literal that caused the R package portability warning.
- Retained the clinical and endpoint limitations added in the preceding
  documentation review.
- Wrapped and left-aligned the spider-plot progression caption so its
  first letter is not clipped in the results pane or PDF/HTML exports.

## OncoPath 1.1.3 (2026-11-08)

### Known release blocker

- The raw waterfall analysis can corrupt patient identities when the
  selected patient-ID column is named `response`: a six-patient
  reproduction yields one responder and one not-evaluable entry. This
  candidate must not be submitted until the internal-column collision is
  repaired and verified in both source and compiled module. See
  `docs/audit/RELEASE_REVIEW_1.1.3_20261108.md`.

### Release documentation review

- Clarified that IHC regional variation includes measurement error as
  well as biology, and that similar consistency and absolute-agreement
  ICCs do not rule out clinically important bias.
- Explained that spatial-compartment tests compare independent case
  groups, not paired locations within a tumor, and that a
  non-significant test does not establish absence of a difference.
- Documented response-rate denominators, responder-only time to
  response, progression-based duration, last-assessment censoring, and
  the absence of a separate death input. DCR is based on best response
  and has no minimum stable-disease duration.
- Added guidance on study independence, sparse-count approximation,
  diagnostic prediction intervals and the uncertainty omitted from
  plug-in predictive values.
- Distinguished R teaching datasets from the separately saved jamovi
  examples. Numerical methods, defaults and clinical cutoffs are
  unchanged by this documentation review.

**Saved analyses can give different results.** jamovi shows the results
stored in a saved file until an option is changed. Re-run a saved
analysis (change any option and change it back) before you rely on it.
No option was added, removed or renamed.

### Results change by design

These came from a pre-submission review that checked every displayed
statistic against an independent calculation (mada, metafor, irr, psych,
lme4, survival, binom.test, fisher.test and hand calculation of RECIST
1.1). The core estimates were confirmed. What changed are cases that
only an ordinary but non-default data coding or option reaches.

#### Treatment Response: Patient-Level Burden (`waterfall`)

- **Percent-of-baseline values are no longer read as growth without
  warning.** Some data record tumor size as a percent of baseline, where
  100 means no change. Such values made every patient progressive
  disease, and with a time variable and no time-0 row nothing was said.
  Now, whenever no value is below zero, a strong warning says that no
  patient can be a complete or partial response and tells you to
  subtract 100 if 100 means no change.
- **Per-visit categories give the best response.** When the
  response-category variable holds a different category at each visit
  (SD, then PR, then PR), the patient’s category is now the best one in
  time order up to the first progression, not the earliest one, and a
  notice says so. That patient is now a partial response.
- Categories written in full (“Partial response”, “Progressive disease”)
  are accepted.
- A patient you mark NE no longer gets a bar and no longer counts toward
  the median line, and a notice names those patients.
- The notices are accurate. Missing values are no longer called
  “excluded” when you supplied a category for that patient, and very
  large growth is listed patient by patient.

#### Swimmer Plot

- **“Unconfirmed best response” only when it is true.** When the same
  response was repeated on every row of a patient (a common export of an
  adjudicated best overall response), the analysis warned that best
  responses were unconfirmed, and the manuscript text said so. The
  warning and that sentence now appear only when a patient’s rows carry
  different responses. ORR and DCR were correct and are unchanged.
- **Rows dropped for a missing start or end time are itemized.** An
  ongoing treatment line with no end date is often left blank. When such
  rows are dropped, the notice now lists the responses and censoring
  values they held, and suggests entering the data cutoff as the end
  time.
- **A grouping variable that changes within a patient skips only the
  group comparison**, with a notice. It used to stop the whole analysis.
- Text “NA” or “N/A” in the response column counts as no recorded
  response rather than NE. Response rows are listed in clinical order
  (CR, PR, SD, PD, NE). “Non-CR/Non-PD” is named as a RECIST 1.1
  category that this analysis does not score. Sort by variable uses each
  patient’s first non-missing value, and the median reference line is
  labeled “Median duration”.

#### IHC Heterogeneity Analysis

- **Proportional differences between regions.** Without a reference
  measurement, two regions measured with different precision are no
  longer reported as differing “with the level”. In a simulation with no
  true difference this happened in 35% of studies with 100 cases and 70%
  with 300; it is now 0% and 1.7%. The pair check is the same as for a
  region against the reference: the slope of the difference must agree
  in direction on each region and on their mean (Krouwer 2008).
- **Pair correlations.** Without a reference, each pair of regions now
  has its own Spearman correlation with a 95% CI. A pair shown to be
  below your correlation threshold now sets the verdict, as a region
  does when a reference is supplied. Such a pair used to be described as
  “not shown to be below it”.
- **Ordinal and binned scores.** Allred-type scores (at most 9
  whole-number values between 0 and 12) are no longer graded by their
  coefficient of variation. They used to be called inadequate despite
  near-perfect category agreement. Measurements with few values are
  described as “an ordinal score or coarsely binned values”.
- A note appears when the systematic-difference margin is finer than the
  steps the values were recorded in. The within-case CV row of the
  reference design is renamed “reference and regions”, which is what it
  pools.

#### Diagnostic Test Meta-Analysis for Pathology

- **The plain-language summary no longer rounds a near-perfect result up
  to perfection.** A pooled sensitivity of 99.98% read “100.0% … detects
  1000 out of 1,000 patients, missing only 0” even when the studies
  contained false negatives. It now shows the digits that matter and
  says the test misses “fewer than 1 in 1,000”. Specificity is handled
  the same way, and very small likelihood ratios print with significant
  digits instead of “0.00”.
- A value just below a band edge (for example 89.96%) is no longer
  described as being in the band above.
- The warning shown when most studies have no false positives (or no
  false negatives) no longer says the likelihood ratio has no limit when
  some studies do have such errors.
- Ordered covariates in the meta-regression are labeled with your
  variable name, and the predictive-values table notes when
  between-study heterogeneity is large.
- The tables, estimates and intervals are unchanged.

### Documentation

- The four vignettes were re-run against this version. Their printed
  output, option descriptions and interpretation guidance now match what
  the analyses show. For example, the IHC vignette’s own example now
  reads “Inadequate sampling”, and the meta-analysis vignette no longer
  equates funnel asymmetry with publication bias.

### Fixes from the jamovi library review of 1.1.2 (2026-10-23)

No statistics or options changed, and saved analyses open as before.

- **Notices look the same in all four analyses** and name their severity
  in words (“Warning: Small sample”), so they no longer rely on color
  alone. They are listed most severe first everywhere. Swimmer Plot’s
  plain-text notice block now uses the same panel as the other three.
- **Treatment Response no longer keeps the previous run’s notices on
  screen.** When a run had nothing to report, the old notices stayed
  visible.
- **Sentence case and American spelling.** Notice titles and status
  labels are no longer in capitals (“Percent change looks like
  proportions”), choices read in sentence case (“Duration (longest
  first)”), and the text uses American spelling throughout (tumor,
  analyzed, color). The color-blind-safe palette has one name in every
  analysis, “Color-blind safe”, with the palette (Okabe-Ito, viridis) in
  parentheses where it differs. The Turkish translations follow.
- **Diagnostic Test Meta-Analysis options are grouped:** Analysis
  Options stays open, and Advanced, Visualization and Reporting options
  are collapsible sections, as in the other analyses.
- **The Treatment Response description no longer points to a
  lesion-level analysis that has not been released.** It says to sum the
  target lesions per patient and visit first.
- **Repository:** test-failure output and a personal settings file are
  no longer tracked, and the module’s tests check what the analyses say
  rather than review notes.

## OncoPath 1.1.2 (2026-10-23)

Versions 1.1.0 (2026-10-19) and 1.1.1 (2026-10-20) were not released to
the jamovi library; this entry covers every change since 1.0.9. **Saved
analyses can give different results.** jamovi shows the results stored
in a saved file until an option is changed, so re-run a saved analysis
(change any option and change it back) before you rely on it.

### Results change by design

#### Swimmer Plot

- **Censoring columns are read only the way you say.** A new **Censoring
  coding** option sets how a Yes/No, TRUE/FALSE or 1/2 status column is
  read. These columns used to be read in a fixed, unstated direction, so
  a “Censored: Yes/No” column put the status arrows on the patients who
  had stopped and halved the reverse Kaplan-Meier follow-up. Numeric 0/1
  (1 = event) and the words alive/censored/dead/event are still read
  automatically, and every reading is stated in a notice. Words such as
  “Completed”, “Progressed” or “Active” describe treatment, not
  follow-up status; the analysis asks for such a column to be recoded.
  Two explicit 0/1 codings are offered: “1 = event, 0 = censored” and “1
  = censored, 0 = event” (a column named “Censored” is usually coded the
  second way, and a 0/1 column whose name contains “cens”, “alive” or
  “ongoing” now raises a warning to check). A column with a single value
  (all 0 or all 1) is no longer classified under Automatic: it can mean
  all events or all censored, so the analysis asks.
- **ORR and DCR need every response value to be a RECIST category** (CR,
  PR, SD, PD or NE; “complete/partial remission” are read as CR/PR). A
  coding such as Response / Stable / Progression used to give ORR 0.0%
  beside a “Response Rate 41.7%”; now the rates are withheld and a
  notice names the value.
- **Best response over several rows is called unconfirmed.** With more
  than one response row per patient, the category behind ORR and DCR is
  the best response up to the first PD, without confirmation of CR/PR or
  a minimum duration for SD; a warning, a table note and the copy-ready
  text say so. Rows sharing a start time are ordered by end time, so row
  order no longer matters.
- The observed-median follow-up fallback uses every patient. When the
  reverse Kaplan-Meier median cannot be estimated, the copy-ready text
  calls the fallback “median observed time” and says it is not the
  length of follow-up.
- **Sort by response ranks a patient by best response**, not by
  whichever row comes first; a PD row after a CR no longer sends the
  patient to the bottom.
- **Reference lines on an absolute time axis** with a common non-zero
  start are no longer drawn at bare durations, off the patient lanes.
- Duplicated episode rows no longer add up to a false “follow-up exceeds
  10 years” warning.

#### Treatment Response: Patient-Level Burden (`waterfall`)

- **New option: Unit of raw measurements (mm or cm).** With a unit,
  progression also requires the RECIST v1.1 absolute increase of at
  least 5 mm over the nadir. The default, “Not stated”, keeps the
  earlier results; the notices say that without the rule progression is
  called more often than RECIST would.
- **With a time variable, best response stops at the first
  progression.**
- **A scan with a measurement but no time is reported**, not dropped in
  silence: a warning counts these scans and names the patients.
- **Rows at the same visit give the same answer in any row order.**
- **A patient with no measured value but a supplied CR/PR/SD/PD category
  is evaluable** (for example PD for clinical progression or death
  before the first scan). Such patients used to be dropped: six patients
  gave DCR 100% (4/4) with one row per patient and 66.7% (4/6) in long
  format. They have no bar, and the plot caption counts them.
- **A supplied “NE” (or “Not evaluable”, “UNK”) category makes the
  patient not evaluable**; it used to be rejected, so the patient kept
  the category computed from the measurement.
- **Raw measurements entered as percentage changes stop the run** with
  the reason (the time = 0 values are not 0%). A warning beside ORR 0%
  was not enough.
- When some patients could not be analysed, the metrics table adds a
  Disease Control Rate over all patients (not evaluable counted as
  without disease control), and the summary table says how many patients
  are in none of its rows.

#### IHC Heterogeneity Analysis

- **Without a reference, every pair of regions is compared.** Each
  region used to be compared with the mean of the others, which spread
  one region’s offset onto the rest.
- **Percentage CIs allow for the uncertainty in the comparison mean**
  (Fieller intervals). The old interval treated that mean as known and
  ruled out differences too often.
- **Proportional bias is flagged only when the slope of the difference
  is significant in the same direction on the reference value, the
  region value and their mean** (Krouwer 2008). Measurement error alone
  tilts a slope on any single one of them, so an unbiased region could
  read “changes with the level”. A small proportional bias (about 10%)
  cannot be told apart from error in a noisy reference with one reading
  per case; such a region still fails the margin, so the verdict still
  blocks it.
- **A region whose correlation with the reference is below your
  threshold as a point estimate** (or, without a reference, such a pair
  of regions) now gives “met, not confirmed” and is named. “Agreement
  thresholds met” used to be reported beside r = 0.74.
- **Ordinal scores are not graded.** When every measurement takes at
  most 5 whole-number values (HER2 0-3+, for example), the CV verdicts
  are replaced by “Not graded: ordinal score” with advice to use
  weighted kappa; a CV of 93% used to give “INADEQUATE” for scores with
  weighted kappa 0.88.
- A warning says when near-zero cases (low Ki-67, for example) carry
  most of the within-case CV. When compartments differ in mean level as
  well as CV, the CV comparison says the difference may reflect the
  level.
- **Identical differences in every case are never ruled out** (binned
  scores used to get a zero-width CI and “agreement thresholds met”).
- **The compartment CV tests use complete cases only**, so lost cores no
  longer make a compartment look less heterogeneous.
- Precision planning for the ICC integrates the exact F-interval width
  (two measurements, ICC 0.90, target width 0.20: 21 cases instead of
  15).

#### Diagnostic Test Meta-Analysis for Pathology

- **Zero-cell studies are kept everywhere under the default setting.**
  Heterogeneity and meta-regression now add 0.5 to all four cells of a
  study with a zero cell, as the bivariate and proportional-hazards
  models always did; they used to drop those studies.
- **Deeks’ funnel-plot test always uses the raw counts**, whatever the
  Zero-cell correction, and gives no verdict when more than a quarter of
  the studies have a zero cell.
- **A model that does not converge reports no numbers.** The bivariate
  model is refitted with up to 5000 iterations; an unconverged fit is no
  longer shown as final.
- Meta-regression interpretation uses the actual fitted design for each
  outcome (see the corrections below).
- **Small cells are disclosed.** When a quarter or more of the studies
  have a cell smaller than 5, a warning says the confidence interval of
  the pooled value is too narrow (about 80% coverage in simulations;
  about 70% or less when the cells are 0 or 1).
- **When three quarters or more of the studies have no false positives
  (or no false negatives)**, a strong warning says specificity (or
  sensitivity), its interval, LR+ (or LR-) and the DOR are set by the
  continuity correction, and gives the raw counts with an exact
  confidence bound. That likelihood ratio is shown but not graded.
- The “+1/N” zero-cell correction carries a warning: it gives zero-cell
  studies almost no weight and covered the true sensitivity in only
  31-55% of simulated meta-analyses.
- Values above 99% are explained per 1,000 (“995 out of 1,000”, not “100
  out of 100”), and between-study variances print with significant
  digits instead of 0.000.

### Other fixes

- **Swimmer Plot:** unreadable milestone values are counted and named;
  milestone names default to the variable’s own name; compact
  dates (20230115) are read under Date/Time; numeric patient IDs stay
  distinct; follow-up over 10 years is a warning; syntax mode quotes
  milestone names and the censoring coding.
- **Treatment Response:** the notices sit at the top, ordered by
  severity; the Annotation tracks box accepts variables; not-evaluable
  patients no longer leave empty bars; the spider plot labels each point
  by its own change; group colours match between plots; a run with no
  evaluable patient stops with the reason; patient keys stay distinct
  when printed numeric IDs coincide.
- **IHC Heterogeneity:** an always-visible scope note; the variance
  table grades shares of the total variance; ICCs state the complete
  cases they rest on; the pooled-value outlier warning that flagged
  ER-negative cases is removed.
- **Diagnostic Test Meta-Analysis:** repeated study identifiers raise a
  strong warning; the participant total counts people, not correction
  pseudo-counts; a meta-regression that fits the data exactly shows
  blank cells instead of SE 0 and z = Inf; study names such as “Smith
  \[2020\]” no longer cut a note short.
- **All analyses:** a value that cannot be computed shows an empty cell,
  never “NaN”; a dataset with no rows (for example after a filter) says
  so; infinite inputs are rejected with the variable and row.

### Example data and documentation

- **`waterfall_raw_longitudinal` in R now holds the same values as the
  jamovi example** (PT01: 50, 30, 25, 20 mm). The R copy used to be a
  different random draw, so R and jamovi users got different categories
  from “the same” example. With raw input and mm it gives CR 1, PR 10,
  SD 4, PD 0 (ORR 73.3%).
- The five bundled example analyses were re-run and saved with this
  version. The raw longitudinal example now uses Raw measurements in mm
  (it was saved as percentage input, which showed ORR 0%); the
  percentage example compares Drug A and Drug B; the meta-analysis
  example uses imaging modality as its covariate.
- README, vignettes and dataset descriptions were rewritten to describe
  only what the four analyses do, with Quick Start code that runs. The
  example data are synthetic.

### Since 1.1.0

- **Swimmer Plot notices wrap long text** to the width of the results
  and show user-supplied text (variable names, values) literally.
- **Example data refreshed** for all four analyses.
- **Unused citations removed** from Swimmer Plot (data.table,
  lubridate).
- **Examples are not run during package checks**, because the example
  datasets are not part of the R package.

### Release-review corrections (2026-10-18)

- Diagnostic meta-regression interpretation uses the actual fitted
  design for each outcome. Sensitivity and specificity may retain
  different reference levels after study exclusions. Ordered and other
  contrast codings are described by their fitted design columns rather
  than incorrectly interpreted as comparisons with a reference category.
  The numerical models are unchanged for default coding. Explicit
  per-factor contrasts are now retained when all factor levels are
  observed; previously they were discarded. If exclusions remove levels,
  the output explicitly discloses contrast regeneration and describes
  the resulting fitted coding.
- Swimmer analyses reject conflicting non-missing groups within a
  patient. Select one fixed patient-level grouping variable for
  between-patient comparisons; episode-specific treatment groups cannot
  define independent patient groups. Missing groups may be filled by
  another episode with the same patient’s single observed group.
- Raw-measurement waterfall analyses calculate baselines without a
  helper-column join, so a selected or unrelated column named `baseline`
  no longer crashes the analysis.
- Unavailable IHC statistics and confidence limits use native empty
  cells, including the descriptive CV and mean inter-regional
  correlation rows.
- Unavailable diagnostic LR/DOR and proportional-hazards SROC test
  statistics use native empty cells rather than displaying `NaN`;
  existing estimates and uncertainty remain unchanged.
- Version 1.1.0 sorts above both 1.0.9 and the earlier 1.0.83
  development builds, restoring monotonic upgrade ordering.

## OncoPath 1.0.9 (2026-10-17)

This release also includes the changes listed under 1.0.83.05 and
1.0.83.02 below. Neither was released on its own; the previous release
was 1.0.83.

### Behaviour changes – saved analyses may produce different results

- **`waterfall`: a patient with only a baseline scan who is coded PD in
  the response-category variable now counts as evaluable PD.** This
  covers clinical progression, new lesions, or death before the first
  follow-up scan. Before, the patient was first listed in the “not
  response-evaluable” warning as Unknown, and the override was applied
  afterwards. The warning now names only patients who stay Unknown.
- **`waterfall`: the evaluable count in the notices is the ORR/DCR
  denominator.** The dropped-patients notice and the small-sample
  warning now count patients classed CR, PR, SD or PD after category
  overrides. Before, they counted patients with a measured response, so
  the overrides were left out.
- **`waterfall`: assessments dated before baseline (negative times) no
  longer count when finding the first progression or the best
  response.**
- **`waterfall`: a patient with a negative raw tumour measurement stays
  Unknown.** A category override no longer reclassifies such a patient,
  and their line is removed from the spider plot.
- **`diagnosticmeta`: the meta-regression note names the reference level
  the model actually uses.** For a categorical covariate the note took
  the alphabetically first level. When the factor’s own order differed,
  the note named the wrong comparator, for example “Automated” instead
  of “Manual”. Levels absent from the analysed studies are also dropped
  before the model’s degrees of freedom are counted.

### Fixed

- **`waterfall`:** confirmation markers and “ongoing” arrows are no
  longer drawn for patients without a bar. A stale “Unknown” row in the
  summary table is removed when a re-run has no Unknown patients.
- **`diagnosticmeta`:** the predictive-values note gives pooled
  sensitivity and specificity to one decimal place (e.g. “85.7%”).
  Before, it printed every digit.
- **`ihcheterogeneity`:** the sentence “The regions are offset in
  opposite directions, so each needs its own calibration” appears only
  when a reference measurement is present.
- **All four analyses:** a table emptied on a re-run (for example after
  removing a variable) now clears completely. Before, it could keep
  hidden row labels, and the table then failed when read back, for
  example from R or when reopening a saved `.omv`.

### Package

- **Citation metadata uses the license identifier GPL-2.0-or-later,**
  matching DESCRIPTION.

### Development build 1.0.83.05 (2026-09-30), released in 1.0.9

#### Package

- **Installable again:** `swimmerplot`, `waterfall`, `diagnosticmeta`
  and `ihcheterogeneity` are back in the module. 1.0.83.04 had removed
  their sources while `NAMESPACE` still exported `swimmerplot` and
  `waterfall`, so the package could not be installed (“undefined
  exports”).
- **Continuous validation:** every pull request and push to master now
  runs R CMD check and the source-tree tests on Ubuntu (R release).

### Development build 1.0.83.02 (2026-09-22), released in 1.0.9

Fixes and quality improvements from the 2026-09-22 jamovi library and
module audit.

#### Package

- **Pruned unused dependencies:** Removed unused `psych` and `stringr`
  packages from Imports.
- **Unified bug-report and issue URLs:** Standardized issue tracking
  links to point consistently to `sbalci/OncoPath/issues`.
- **Differentiated example dataset descriptions:** Clarified
  `waterfall_raw_longitudinal` dataset description to distinguish it
  from the basic percentage dataset in jamovi data picker.

#### `diagnosticmeta`

- **Single-paragraph analysis description:** Folded analysis description
  into a single paragraph to prevent truncation in jamovi library
  listings.
- **Preserved state in forest plot:** Annotated state fallback
  properties for pooled sensitivity and specificity during legacy state
  restorations and image exports.
- **Robust YAML encoding:** Escaped non-ASCII Greek and superscript
  characters in table titles to avoid locale-dependent parsing warnings.

#### `waterfall`

- **Correct table column format:** Changed percentage format token from
  `percent` to valid jamovi format specifier `pc`.
- **Cleaned internal variable naming:** Renamed stable-disease count
  variable in explanations to avoid collision with standard-deviation
  heuristics.

## OncoPath 1.0.83 (2026-09-21)

Fixes from the 2026-09-16 jamovi library review. No statistics or
options changed.

### Package

- **`waterfall` runs again, and the person-time, milestone and
  event-marker tables in `swimmerplot` are back.** `magrittr` is back in
  Imports, and its `%>%` pipe is imported into the package namespace.
  This fixes the 1.0.81 regression.
- **R callers can use `%>%` and `%||%` from OncoPath again,** as in
  1.0.6.
- **The translation catalogs now hold only OncoPath’s own strings.**
  1.0.81 shipped the catalogs of the whole ClinicoPath project: 31,690
  entries and 7.3 MB of runtime files for a module that uses about 1,500
  strings. They now carry 1,510 entries (about 440 KB), and every
  Turkish translation is kept.
- **Five plots redraw and export without re-reading the dataset:** the
  `diagnosticmeta` forest, SROC and funnel plots, the swimmer plot, and
  the `waterfall` spider plot. The waterfall plot still reads the data
  when it redraws, because its annotation tracks come from it.
- **The References panels now cite the packages each analysis uses:**
  `swimmerplot` adds data.table and lubridate, and `waterfall` adds
  ggrepel, patchwork and survival.
- **Notice titles are readable in the dark theme.** In `diagnosticmeta`,
  `ihcheterogeneity` and `waterfall` the error and information titles
  used fixed colours that fell below 3:1 contrast on a dark background;
  titles now take the theme’s text colour, and the coloured border still
  shows the severity. The Copy-Ready Report card in `swimmerplot` no
  longer paints a white background.

### `diagnosticmeta`

- **Summaries in Turkish (or any language other than English) no longer
  print “Inf”, or stop, when a likelihood ratio cannot be estimated.**
  The text chose its paragraphs by comparing a translated word with
  English. Each performance band is now a complete translatable
  sentence. In English, the final “do not both reach the good band”
  summary no longer repeats the two band names given above it.
- **The likelihood-ratio notes for a pooled specificity or sensitivity
  near 100% are no longer cut short.** In languages without a
  translation they ended at “(specificity”; in Turkish the unstable
  negative-LR note stopped the summary with a formatting error.

### `ihcheterogeneity`

- **Copy-ready report sentences read correctly in Turkish.** The
  correlation sentence repeated a postposition (“ile ile”) because a
  phrase was spliced into it. Each grade now has its own sentence.
  Without a reference measurement, the English sentence reads
  “correlation with one another” instead of “correlation between
  regional measurements”.
- **The note shown when the psych package is unavailable prints its
  confidence interval as “95% CI 0.62 to 0.91”** instead of in square
  brackets, which could cut the sentence short.

## OncoPath 1.0.81 (2026-09-09)

### Known issue

- **`waterfall` did not run in this release, and three `swimmerplot`
  tables failed.** `magrittr` was dropped from Imports while both
  analyses still use its `%>%` pipe. jamovi stopped with
  `could not find function "%>%"`, which affected all of `waterfall` and
  the person-time, milestone and event-marker tables in `swimmerplot`.
  Fixed in 1.0.82.02.

### `diagnosticmeta`

- **The proportional-hazards SROC table now reports the area under the
  curve.** A new row gives AUC = 1/(1 + theta) with a delta-method
  standard error. Before, the note quoted the formula but the value
  never appeared. An AUC below 0.70 raises a strong warning. Below 0.50
  it raises an error asking you to check the TP/FP/FN/TN column
  assignment.
- **I-squared in the Heterogeneity Assessment table now agrees with its
  tau-squared column.** It is taken from metafor’s fitted model instead
  of Higgins’ (Q - df)/Q, so it matches a refit in metafor. Values can
  differ from 1.0.6.
- **The SROC plot now uses the same zero-cell-corrected counts as the
  forest plot and the bivariate model,** so a zero-cell study no longer
  sits in a different place on the two figures.
- **Fixed-effects fits no longer break the SROC plot.** When mada cannot
  summarise the model, the pooled point comes from the fitted
  coefficients, and a caption explains that fixed effects give no SROC
  curve (choose REML to get one).
- **More problems now reach the Notices panel, and the panel refreshes
  when options change.** New notices cover a failed bivariate (Reitsma)
  model, zero cells when no correction is selected (mada then applies
  its default 0.5 inside the models), and missing required variables.
  Deeks’ test with fewer than 10 studies is now a warning that states k.

### `ihcheterogeneity`

- **Power analysis now uses the correlation shown in the Reproducibility
  table,** the mean of the per-region Spearman correlations, instead of
  a second, different r. The Spearman variance inflation (1.06) now
  applies to every row, so power for the small, medium and large-effect
  scenarios is slightly lower and required sample sizes are about 6%
  higher.
- **Two statistics no longer mislead at the extremes.** A constant
  non-zero paired difference now shows no p-value instead of p = 0,
  because the t statistic is undefined. Per-case CVs above 500% are no
  longer dropped from the mean CV, which biased it towards
  “homogeneous”.
- **The compartment variability test is named for what it tests:**
  “Brown-Forsythe test (spread of per-case CV)” replaces “Levene’s Test
  (CV Variance)”. Its interpretation says it compares how spread out the
  CVs are between compartments, not which compartment is more
  heterogeneous on average.
- **A new Notices panel gives strong warnings when the ICC cannot be
  estimated or when there are fewer than 10 cases.** Without an ICC the
  table shows a mean Spearman correlation, which is not a reliability
  coefficient, and the ICC(3,1) consistency row no longer appears next
  to an ICC marked “not estimable”.
- **Measurement columns set as nominal with a numeric data type are now
  accepted** instead of stopping with “non-numeric argument to binary
  operator”.

### `swimmerplot`

- **Median follow-up now shows its confidence interval and names the
  method used.** In Advanced Clinical Metrics the reverse Kaplan-Meier
  median (Schemper & Smith 1996) carries its CI, and the interpretation
  says whether that estimate is shown or the plain median of observed
  durations, which understates follow-up.
- **Outputs no longer go stale.** The export tables and copy-ready text
  refresh when Date format, Time input type or Time display changes, and
  the Important Information panel clears when grouping, event or
  analysis options change. A notice states that raw start and end values
  are used as-is in the selected time unit. The exported summary drops
  `mean_follow_up`, a copy of `mean_duration`.

### `waterfall`

- **Tables no longer double their rows** when jamovi re-runs the
  analysis without clearing results (Clinical Response Metrics,
  Time-to-Response & Duration of Response, Person-Time Analysis, both
  group-comparison tables, and the “Unknown / not evaluable”
  response-category row).
- **One patient whose measurements are all missing no longer empties the
  time-to-response and duration-of-response table for the whole
  cohort.**
- **The Clinical Significance panel counts only evaluable patients
  (CR/PR/SD/PD),** matching the response-rate denominators; it
  previously also counted patients in the unknown category.
- **Interface changes:** the regulatory-use disclaimer is a strong
  warning instead of a red error; choosing a time variable no longer
  ticks Spider plot automatically; “Time-to-response & duration of
  response (KM)” moved to Clinical Reporting Options; two Person-Time
  columns are renamed “Median time to best response” and “Median time in
  response”.

### `swimmerplot` and `waterfall`

- **Comparing three or more groups no longer prints “OR = NA”.**
  Fisher’s exact test gives an odds ratio only for 2x2 tables, so these
  rows read “Fisher’s exact test”, and a note says the ORR and DCR
  p-values are not adjusted for multiple testing. `waterfall` also
  explains when a test was skipped.

### Package

- **English and Turkish translation catalogs ship with the module, and
  more of the output can be translated:** translatable strings rose from
  1 to 212 in `diagnosticmeta` and from 10 to 291 in `ihcheterogeneity`,
  with smaller gains in `swimmerplot` and `waterfall`. Option labels use
  sentence case, and panel headings take the theme colour so they stay
  readable in dark mode.
- **Unused dependencies and helpers were removed:** `cluster` and
  `tidyr` are no longer in Imports, and the exported helpers
  `raw_to_prob()`, `bootstrapIDI()` and `clinicopath_startup_message()`,
  which no OncoPath analysis used, are gone. The re-exports of `%>%` and
  `%||%` were also dropped; they return in 1.0.82.02.

## OncoPath 1.0.6.04 (2026-08-23)

All four analyses went through a full audit, fix, review and
release-review cycle this week, each closed by an adversarial
verification pass that re-derived every changed statistic against an
independent implementation. Two analyses carry breaking option changes;
they are listed first.

### Breaking changes

- **`diagnosticmeta`: two zero-cell correction keys were
  renamed.**`treatment_arm` is now `zero_cells` and `empirical` is now
  `reciprocal_n`. The old names are the literature’s terms (Sweeting et
  al. 2004) for procedures this analysis never implemented –
  “treatment-arm” adds 0.5 to every cell of the affected study, and
  “empirical” uses the reciprocal of the opposite-arm size – whereas the
  code adds 0.5 to the zero cells only, or 1/N to all cells. The options
  now say what they do. R callers passing the old keys get a clear “must
  be one of” error; the jamovi GUI is unaffected.
- **`ihcheterogeneity`: the `bias` analysis focus was removed.** It was
  computationally identical to `reproducibility` (one sentence of prose
  apart; the bias table is computed whenever a reference is supplied
  regardless of focus). The `reproducibility` level is retitled
  “Reproducibility & Bias Assessment”. R callers passing
  `analysis_type = "bias"` get a clear error.
- **`ihcheterogeneity`: the report-sentences and methodology panels are
  now opt-in.** Two new options, “Copy-ready report sentences” and
  “Methodology & assumptions” (both off by default), gate roughly 7 KB
  of explanatory HTML that previously rendered on every run.

### `diagnosticmeta` – Fixed, statistical

- **The proportional-hazards SROC table tested the wrong null
  hypotheses.** Both parameters were tested against zero. For theta the
  no-accuracy null is theta = 1 (the chance diagonal; theta near 0 is a
  near-perfect test), so the printed p-value rewarded good tests for the
  wrong reason. The between-study variance cannot be Wald-tested against
  zero at all (it sits on the boundary of its parameter space). Theta is
  now tested against 1, the variance carries no p-value, and a table
  note explains both.
- **The bivariate and SROC sections were fitted to different data.**
  Under the default zero-cell setting the bivariate model received
  mada’s “single” continuity correction (0.5 added only to zero-cell
  studies) while [`mada::phm`](https://rdrr.io/pkg/mada/man/phm.html)
  ran on its library default, which corrects every study when any zero
  cell exists. Both now use the same policy.
- **Prediction intervals use t on k-2 degrees of freedom,** not a normal
  quantile, per Riley et al.
  2011. With the small study counts typical of diagnostic meta-analysis
        the normal interval was materially too narrow – understating
        exactly the between-study uncertainty the interval exists to
        show. The table note names the distribution and degrees of
        freedom used.
- **Meta-regression gained the Knapp-Hartung adjustment and an omnibus
  test.** Inference is t-based (z for fixed-effect models, where the
  adjustment is undefined), an omnibus QM/F test is reported per model
  so a multi-level factor covariate can be judged as a whole, and the
  output now says plainly that two separate univariate models (logit
  sensitivity, logit specificity) are fitted – not a joint bivariate
  meta-regression. The statistic column is retitled accordingly.
- **The fitted between-study variance components are reported:**
  tau-squared for logit sensitivity and logit false-positive rate, and
  the correlation between logit sensitivity and logit specificity (the
  threshold-effect indicator), sign-corrected for mada’s
  parameterisation and flagged when it is estimated at the +/-1
  boundary.
- **The Deeks funnel plot and Deeks’ test now describe the same
  studies.** The test applied a 0.5 correction to zero-cell studies so
  their odds ratio was finite; the plot computed the odds ratio on raw
  counts, so those same studies became infinite and were silently
  dropped from the figure. The plot now applies the identical correction
  and says so in its subtitle.
- **Per-study Wilson score confidence intervals were added to the
  Individual Study Results table,** the same intervals the forest plot
  draws, honouring the chosen confidence level.

### `diagnosticmeta` – Fixed, behaviour and presentation

- **Warnings have a home.** Every runtime warning – excluded studies,
  substantial heterogeneity, meta-regression failures, the small-k Deeks
  caution, zero-cell corrections – used to be appended to the end of the
  ninety-line “Getting Started” panel, with Bootstrap alert classes
  jamovi does not style, and nothing reset them between runs, so the
  same banner accumulated once per option change. They now render in a
  dedicated Notices panel at the top of the results, rebuilt on every
  run.
- **The meta-regression checkbox’s enable rule was written in R
  syntax**and never engaged; the checkbox was always enabled. It now
  enables only when a covariate is assigned.
- **Two display checkboxes were dead until every variable was
  assigned**(Analysis Summary, Clinical Interpretation) and Clinical
  Interpretation stayed hidden after a too-few-studies rejection,
  because `.init()` hid the panels imperatively and the restore sat on
  an unreachable path. The declarative visibility rules now govern.
- The “high contrast” palette drew white points on the white plot
  background; the instructions said “at least 2 studies” while the
  analysis requires 3 and documented a “DerSimonian-Laird” method that
  is not in the menu; stale summary and SROC content survived method and
  model-toggle changes; the zero-cell correction control sat outside
  every section; table notes were HTML-escaped (apostrophes showed as
  `&#39;`); internal method keys (“reml”) appeared in notes; mada’s “non
  zero decimal places” warning fired on every corrected run. All
  corrected.

### `ihcheterogeneity` – Fixed, statistical

- **The spatial plot measured the wrong thing.** It pooled every
  measurement of every case in a compartment into one coefficient of
  variation – between-patient biological spread – while the spatial
  table beside it (correctly) averaged per-case CVs. The two could rank
  compartments in opposite orders on one screen. The plot now uses the
  table’s per-case computation.
- **The Kruskal-Wallis compartment test treated 4-5 measurements per
  patient as independent observations,** inflating its sample size
  roughly k-fold and biasing the p-value anticonservatively. It now
  compares one per-case summary value per patient and says so in a note.
- **One biopsy against the whole section is allowed again.** The
  reference + single-region design – the classic agreement question –
  was rejected by a gate written for inter-regional studies, and the ICC
  gate counted regions rather than measurement columns, so even when
  allowed it would have fallen back to a correlation. ICC(2,1) for this
  design now matches
  [`psych::ICC`](https://rdrr.io/pkg/psych/man/ICC.html) exactly.
- **Every panel grades variability and correlation against the
  thresholds you set.** The Key Findings line, the spatial table and
  plot, the plain-language summary and the variability plot’s reference
  lines each carried their own hard-coded bands (15/30, 0.80/0.60), so
  one run could call the same CV “Low” in one place and “Moderate” or
  “High” in another – including at the default threshold. All now use
  the configured CV and correlation thresholds, with the bands stated in
  a note.
- The required sample size for the observed-effect power row omitted the
  Spearman variance inflation its own power calculation applied (about
  6% understated); the “stratified” sampling note falsely claimed
  “results are adjusted for sampling design effects” when no adjustment
  exists anywhere in the analysis.

### `ihcheterogeneity` – Fixed, behaviour and presentation

- **Tables no longer duplicate their rows**when jamovi re-runs the
  analysis after a data-cell edit, which does not trigger the
  clear-on-change rules.
- Empty data, a spatial variable with fewer than two usable regions,
  regions with a single case, and a power-analysis request without a
  reference measurement each produced a blank or silently-empty output;
  each now explains itself. A latent crash in the psych-missing fallback
  (a note written to a panel type that has none) is fixed. Six white
  panels were unreadable in jamovi’s dark theme.

### `swimmerplot` and `waterfall`

- **Response rates use the RECIST-evaluable population**(CR, PR, SD, PD)
  as the denominator in both analyses, disclosed in the output, with
  confidence intervals computed on that denominator.
- **`swimmerplot`:** datetime event markers were shifted twice;
  milestones on an epoch date are refused with a message rather than
  plotted at zero; median follow-up uses the reverse Kaplan-Meier method
  (Schemper & Smith); progression is referenced to the nadir;
  ISO-formatted date strings are detected; the HTML builders moved to
  `R/swimmerplot_html.R` and the static explanatory blocks were wrapped
  for translation.
- **`waterfall`:** warnings are guaranteed to render even when the
  analysis stops early; fixed-row tables are built once rather than
  rebuilt every run; nadir-related wording corrected.

### Testing

Each analysis ships with a release-review test file that pins the
defects above against independent references
([`mada::reitsma`](https://rdrr.io/pkg/mada/man/reitsma.html),
[`mada::phm`](https://rdrr.io/pkg/mada/man/phm.html),
[`metafor::rma`](https://wviechtb.github.io/metafor/reference/rma.uni.html),
[`psych::ICC`](https://rdrr.io/pkg/psych/man/ICC.html),
[`irr::icc`](https://rdrr.io/pkg/irr/man/icc.html),
[`stats::kruskal.test`](https://rdrr.io/r/stats/kruskal.test.html),
hand-coded Deeks 2005 and Fisher-z formulas). Combined suites at
release: `diagnosticmeta` 266, `ihcheterogeneity` 215 assertions, 0
failures, 0 errors. Every option panel was rendered headlessly in
jamovi’s own client with no swallowed exception.

## OncoPath 1.0.6.03 (2026-08-22)

This release corrects interpretation text that overstated what the
statistics support, removes clinical advice from results, and stops
third-party package notices appearing in the results pane.

### Fixed – statements that were not true

- **`diagnosticmeta`: a non-significant Deeks’ test no longer means low
  publication-bias risk.** The Clinical Interpretation panel read a
  non-significant result as evidence that publication bias is unlikely.
  Deeks’ funnel-plot asymmetry test is recommended only when at least
  ten studies are available and has low power below that, so a
  non-significant result there is uninformative rather than reassuring.
  The panel now reports what was tested, states how many studies entered
  it, and explains that failing to detect asymmetry does not establish
  its absence.

- **`ihcheterogeneity`: the sampling verdict is named for what it
  measures.** A verdict reading “ADEQUATE SAMPLING” was issued from
  correlation and coefficient-of-variation thresholds alone. It is
  renamed to state that the agreement thresholds were met, which is what
  the computation actually shows, and the accompanying text no longer
  implies the sampling strategy is validated for use.

### Changed – results no longer give clinical advice

- Verdicts on fitness for clinical use and instructions about patient
  management have been replaced by descriptions of what was measured and
  how to read it. Methodological guidance about running the analysis is
  unchanged.

### Fixed – output hygiene

- **R package chatter no longer appears in Analysis Notes.** jamovi
  surfaces [`message()`](https://rdrr.io/r/base/message.html) and
  [`warning()`](https://rdrr.io/r/base/warning.html) conditions to the
  user, so third-party notices leaked into results. Package chatter and
  deprecation notices are now suppressed at the call sites, while
  substantive warnings still reach you.

- **A malformed reference no longer prevents results from rendering.** A
  citation with an empty publication year caused a serialization failure
  that produced no output at all, with an error mentioning `serialize`
  rather than anything about the analysis. All references now carry a
  year.

## OncoPath 1.0.4 (2026-08-07)

No statistical changes. Two runtime dependencies were added to
`Imports`, and the documentation was overhauled.

### Fixed

- **`ggrepel` and `patchwork` were used at runtime but not
  declared.**`R/waterfall.b.R` calls
  [`patchwork::wrap_plots`](https://patchwork.data-imaginist.com/reference/wrap_plots.html)
  when assembling multi-panel figures and
  [`ggrepel::geom_text_repel`](https://ggrepel.slowkow.com/reference/geom_text_repel.html)
  when labelling outliers, but neither package appeared in
  `DESCRIPTION`. jamovi installs a module’s `Imports` the first time it
  is used and cannot fetch a missing package on demand, so a user
  without these already installed would have hit a failure at plot time
  rather than at install time. Both are now in `Imports` (22 packages,
  one per line).

### Note

- Apart from the dependency fix above, this is a version and date bump:
  1.0.3 -\> 1.0.4 across `DESCRIPTION`, `jamovi/0000.yaml` and the four
  analysis definitions, plus `temp/` and `backups/` added to
  `.Rbuildignore` and `.gitignore`. No statistical method and no output
  definition changed between 1.0.3 and this release. Everything
  substantive from this development cycle is documented under 1.0.3
  below, which was tagged without release notes.

### Documentation

All 21 files under `vignettes/` were audited against `jamovi/0000.yaml`
and the generated wrapper signatures. These articles are published to
<https://www.serdarbalci.com/OncoPath/articles/>; `vignettes/` is
excluded by `.Rbuildignore` and there is no `VignetteBuilder`, so none
of this affects `R CMD check`. Every example added below was executed
against the bundled datasets before being written down.

- **Option coverage went from 56% to 100%.** Of the 120 options across
  the four shipped analyses, 53 were not mentioned anywhere in the
  documentation; none remain.
- **`ihcheterogeneity` had no documentation whatsoever** – 18 of its 19
  options were unmentioned and no article referred to it.
  `ihcheterogeneity-comprehensive.Rmd` is new: what the analysis is for
  (a biopsy score describes the core, not the tumour), the data layout,
  a worked run reporting ICC(2,1) 0.663 against ICC(3,1) 0.658 and why
  both are shown, the variance decomposition that attributes 34.2% of
  total variance to within-case sampling, and why the post-hoc power row
  should not be used for planning.
- **The 447-line `diagnosticmeta` article never called
  [`diagnosticmeta()`](https://www.serdarbalci.com/OncoPath/reference/diagnosticmeta.md).**
  It described the bivariate and HSROC models at length without a single
  executable example, so the argument names and their scales appeared
  nowhere. It now carries a worked run against the bundled
  `diagnostic_studies` data with the returned pooled sensitivity (75.5%,
  CI 69.1-80.9), specificity (89.8%, CI 85.7-92.8), HSROC parameters,
  heterogeneity and Deeks’ test. Two argument traps are called out:
  `confidence_level` is a **percentage on a 50-99 scale** (passing
  `0.95` errors), and `zero_cell_correction` has no `continuity` level –
  the four accepted values are `none`, `constant`, `treatment_arm` and
  `empirical`. The Deeks’ result on five studies is presented as a
  caveat rather than a finding, since the test needs roughly ten.
- **The waterfall article demonstrated
  nothing.**`06-function-waterfall.Rmd` pulled a dataset from
  `ClinicoPathDescriptives`, called
  [`library(ClinicoPath)`](https://rdrr.io/r/base/library.html) rather
  than [`library(OncoPath)`](https://www.serdarbalci.com/OncoPath/), and
  its three code chunks printed placeholder strings with
  [`cat()`](https://rdrr.io/r/base/cat.html) instead of calling
  [`waterfall()`](https://www.serdarbalci.com/OncoPath/reference/waterfall.md).
  It has been rewritten around the bundled `waterfall_percentage_basic`
  and `waterfall_raw_longitudinal` datasets, with the RECIST category
  breakdown and clinical metrics it actually returns (ORR 35.0%, CI
  15.4-59.2; DCR 80.0%, CI 56.3-94.3), the raw/spider input path, and a
  table of the fifteen previously-undocumented options. Note
  `sortDirection` takes `"conventional"` or `"reverse"`, not
  `"decreasing"`.
- **`swimmerplot`’s `censorVar` was undocumented**, along with
  `customReferenceDate`, `showGlossary`, `showCopyReady` and
  `showAbout`. `censorVar` matters more than its obscurity suggests:
  without it a bar that ends because follow-up ended is drawn the same
  as one that ends because the event occurred, which is the commonest
  way a swimmer plot misleads.
- **Seven articles refer to analyses OncoPath does not ship, and now say
  so.** `clinicalheatmap`, `ggoncoplot`, `recist`, `classification`,
  `decisiongraph`, `digitalvalidation` and `haralicktexture` are all on
  development or test menu routes in the umbrella ClinicoPath module and
  reach no user today. Separately, several articles use `agreement`
  (**meddecide**) and `survival` (**jsurvival**), and now name the
  module to install for those steps. Nothing was deleted.

## OncoPath 1.0.3 (2026-08-05)

An end-to-end pre-release review of all four shipped analyses –
`waterfall`, `swimmerplot`, `diagnosticmeta` and `ihcheterogeneity` –
reading each chain from the user interface through the backend to the
rendered output, and checking every statistic against an independent
implementation. Several of the defects below changed reported response
rates, durations of response, variance components and publication-bias
conclusions, so results produced with earlier versions of these analyses
should be re-run.

### Fixed

#### Treatment Response (`waterfall`)

- **Progression was measured from baseline instead of from the patient’s
  nadir.** RECIST v1.1 defines progressive disease relative to the
  smallest tumour burden recorded so far, not relative to the first
  scan. A patient going 100 -\> 60 -\> 78 mm is +30% over their nadir –
  progression – but still -22% from baseline, so they were counted as
  censored and their duration of response ran on to last follow-up.
  Every duration-of-response summary and the Kaplan-Meier curve built
  from it were inflated. `.progressionTimes()` now carries the running
  [`cummin()`](https://rdrr.io/r/base/cumsum.html) of the burden.
- **A response-category override outside CR/PR/SD/PD was silently
  converted to `NA`.** `recist_category` is a factor with levels
  CR/PR/SD/PD/Unknown, so assigning an unrecognised label produced `NA`
  with only an invalid-factor-level warning. If every row was overridden
  the whole column went `NA` and the run aborted downstream with
  `missing value where TRUE/FALSE needed`. Unrecognised labels are now
  reported and rejected.
- **Objective response and disease control rates were computed over
  assessment rows, not patients, on some processing paths.** The same
  90-observation dataset gave ORR 100% when it held 30 patients with 3
  rows each and ORR 33.3% when it held 60 patients with 3 rows each,
  because the row count decides which processing path runs. Every path
  now collapses to one row per patient before counting, and unevaluable
  rows no longer inflate the denominator.
- **Physical limits on tumour measurements were never enforced.** The
  Response Value option text had always promised that shrinkage would be
  capped at -100%, and the code never applied the cap. Worse, a negative
  raw measurement flips the sign of `((current - baseline) / baseline)`,
  so a growing tumour was reported as a response. Both are now handled
  at a single convergence point (`.enforceMeasurementLimits()`), and the
  cap is announced in the always-visible notices panel rather than the
  validation panel that is cleared when validation otherwise passes.
- **Patients dropped for a missing or zero baseline simply vanished from
  the cohort, and patients with only a baseline scan were scored SD.**
  With a time variable, a baseline-only patient produced
  `((baseline - baseline) / baseline) x 100` = 0% change and was
  categorised as stable disease, although a patient with no
  post-baseline assessment is not response-evaluable at all. Both groups
  are now reconciled against the input and reported.
- **The exported response-category column was written against the wrong
  patients.** The path without a time variable took
  [`rownames()`](https://rdrr.io/r/base/colnames.html) of a dplyr tibble
  – always `"1"`…`"k"`, never the source row numbers – after that frame
  had been collapsed to one row per patient and re-sorted into
  patient-ID order. Rows are now matched back by patient ID.
- **The ORR/DCR confidence intervals used a different denominator from
  the rates themselves.** The interval was computed on
  [`nrow()`](https://rdrr.io/r/base/nrow.html), which includes Unknown
  and unevaluable patients, while the point estimate counted only
  CR/PR/SD/PD – so the printed rate could fall outside its own interval,
  for example ORR 50.0% displayed with a 95% CI of 28.8-46.8%. The
  copy-ready report sentences shared the same defect and the same fix.
- **The copy-ready “Main Results” paragraph rendered as nothing whenever
  a response category had no
  patients.**[`dplyr::count()`](https://dplyr.tidyverse.org/reference/count.html)
  drops unobserved factor levels, so subsetting for an absent category
  returned `integer(0)` – not `NULL`, so the `%||% 0` fallback never
  fired – and [`sprintf()`](https://rdrr.io/r/base/sprintf.html) with a
  zero-length argument returns `character(0)`, which
  [`paste0()`](https://rdrr.io/r/base/paste.html) then collapses away.
- **The to-do, validation and clinical-summary panels ignored guided
  mode and were always on screen.** A jamovi `visible:` expression
  beginning with `!` fails jmvcore’s routing regex, so
  `(!enableGuidedMode)` evaluated to a raw truthy string. Rewritten as
  `(enableGuidedMode:FALSE)`.
- **The waterfall and spider plots did not refresh when `barAlpha`,
  `barWidth`, `minResponseForLabel`, `seed`, `timeVar`, `annotationVars`
  or `showCategoryLabels` changed.** Those options are read when the
  figure is drawn but were missing from `clearWith`.

#### Swimmer Plot (`swimmerplot`)

- **“Relative (all start from 0)” anchored each row at zero instead of
  each patient.** A swimmer plot is multi-row per patient by
  construction, so row-wise rebasing stacked every episode of a patient
  back onto t = 0, corrupting total person-time, mean and median
  duration, follow-up density and the reverse Kaplan-Meier median – in
  the default configuration, and invisibly in any fixture with one row
  per patient. Lanes, milestones and events are now all measured from
  the patient’s earliest start.
- **Milestone markers were paired with lanes by position, so they landed
  on the wrong patients.** Milestone columns were read from the
  unfiltered data while the patient table had already had rows removed;
  one dropped row shifted every later patient’s markers onto somebody
  else’s lane and discarded the last patient’s milestone, silently, in
  both the figure and the Milestone Event Summary. For multi-episode
  patients the same milestone was also handed to both rows,
  double-counting it and producing a negative re-based copy on the later
  episode. Milestones are now collapsed to one row per patient and
  realigned by patient ID.
- **Ongoing-treatment arrows were inferred from the longest follow-up.**
  Treating “largest end time” as evidence of still being on treatment at
  data cutoff is wrong in the common case – the patient with the longest
  follow-up is often the one who died last. Arrows are now drawn only
  from an explicit censoring variable, using the same helper as the
  median-follow-up calculation, and no arrows are drawn when there is
  none.
- **Every event-marker glyph was the empty string, so event markers were
  invisible.** The symbols that once populated the glyph table were
  deleted rather than escaped during a non-ASCII sweep, and
  [`ggswim::scale_marker_discrete()`](https://chop-cgtinformatics.github.io/ggswim/reference/scale_marker_discrete.html)
  therefore drew nothing for every labelled event. Restored as
  print-safe geometric symbols ( ) that survive PDF and Word export.
  Glyph pattern matching was tightened at the same time so that short
  patterns match as whole words – a bare “ct” had been matching
  “Infarction” and “Reaction”.
- **Adding a milestone wiped the CR/PR/SD/PD colouring from the whole
  figure.** Mapping milestones to `color` added a second
  `scale_color_manual()` containing only milestone names; ggplot2
  permits one colour scale per plot, so it replaced the lane scale and
  every response category fell through to `NA` grey. Milestones are now
  mapped to shape only.
- **A custom reference line crashed the plot on an absolute date
  scale.** lubridate does not export
  [`months()`](https://rdrr.io/r/base/weekday.POSIXt.html) (`months` is
  a base generic), so `lubridate::months()` threw – and months is the
  default time unit, so this killed the plot out of the box. The Period
  constructors also reject fractional amounts while
  `customReferenceTime` is an unconstrained number, so 12.5 crashed too.
  Now built with
  [`lubridate::duration()`](https://lubridate.tidyverse.org/reference/duration.html).
- **The copy-ready manuscript text asserted an objective response rate
  of 0.0% where the metrics table declined to make the claim.** ORR and
  DCR are defined only for RECIST-coded responses; with codings such as
  “Responder”, 0/1 or “Grade 1” nothing normalises to CR/PR/SD/PD and
  the numerator is legitimately zero, which read as a genuine ORR of
  0.0% with an exact binomial interval attached. The guard existed in
  one place only; both now go through one shared helper.
- **The summary table could show a median follow-up outside its own
  range.** The observed range was printed beside the reverse
  Kaplan-Meier median rather than the observed one. The estimator is now
  named, and the range stays attached to the observed median.
- **Rows excluded before validation were never
  disclosed.**`.validateClinicalData()` ran on the already-filtered
  frame, so its “these will be excluded” warnings could not fire for the
  rows an earlier filter had dropped; those patients disappeared from
  the figure and from every denominator with nothing said.
- **The plot and milestone table did not clear on `maxMilestones` or the
  milestone name options, and the export tables did not clear on
  `timeDisplay` or `timeUnit`.**
- **The ggswim fallback subtitle always read “ggswim unavailable”
  instead of the real error.** The helper signature is
  `(patient_data, milestone_data, event_data, opts, stats, error_message)`,
  and the error was being passed positionally into `milestone_data`,
  where it was discarded.

#### Diagnostic Test Meta-Analysis (`diagnosticmeta`)

- **Deeks’ funnel-plot asymmetry test was specified incorrectly and
  could report “no asymmetry” where Deeks’ own specification finds it.**
  The effective sample size must be `4.n1.n0/(n1+n0)`, the regression of
  log diagnostic odds ratio on `1/sqrt(ESS)` must be weighted by ESS,
  and the slope referred to a *t* distribution on *k* - 2 degrees of
  freedom; the code used inverse-variance weights and a normal
  reference. The accompanying funnel plot has been switched to log DOR
  against `1/sqrt(ESS)` so that plot and test show the same thing – it
  previously drew the conventional Egger-style precision axis, which
  Deeks et al. showed is misleading for diagnostic accuracy data because
  log DOR and its standard error are intrinsically correlated, so a
  visibly symmetric funnel could sit beside a significant asymmetry
  p-value (Deeks, Macaskill & Irwig 2005, *J Clin Epidemiol* 58:882-93).
- **A single missing cell count aborted the entire analysis, and
  negative counts were dropped in silence.** The pre-exclusion study
  count was computed but never used, so the reported number of studies
  was the post-exclusion count with no indication that anything had been
  removed. Unusable studies – missing or negative cells, or no diseased
  or no non-diseased participants – are now excluded explicitly and
  listed.
- **The zero-cell option “None” applied a heavier correction than either
  option that advertises one.**`mada`’s default
  `correction.control = "all"` adds 0.5 to all four cells of *every*
  study as soon as one zero cell appears anywhere; “None” now sets
  `correction.control = "single"`, so only the affected studies are
  corrected. The disclosure block was also gated on the method not being
  “none”, making it the one setting that said nothing. The option is
  retitled “None (correct only zero-cell studies)”.
- **Meta-regression was guarded on the number of studies rather than on
  residual degrees of freedom.** A four-level covariate on five studies
  leaves none: `metafor` silently drops redundant predictors and the
  table then looks normal while describing a different model. Rows are
  also labelled with the user’s covariate name – the model is fitted on
  an internal column literally named `covariate`, so they had read
  “covariate”, “covariateB”, and so on.
- **Warnings were written into a panel that `.run()` had already
  hidden** as soon as all five variables were chosen, so a missing cell
  produced a completely blank analysis with no explanation anywhere on
  screen.
- **Study-level sensitivity and specificity were shown as proportions
  while the pooled table showed percentages** – 0.82 next to 81.59 for
  the same quantity on one screen. Per-study values are now percentages
  to one decimal place.
- **The forest and SROC plots did not clear on `method`,
  `bivariate_analysis` or `confidence_level`, and the SROC region legend
  said “95%” unconditionally**, which became wrong once the ellipse
  started honouring the chosen confidence level. The legend now names
  the actual level and identifies the region as a confidence region for
  the summary point.

#### IHC Heterogeneity (`ihcheterogeneity`)

- **The variance decomposition reported quantities that were not
  components of a common total.** On a 20-case example the between-case
  row read 102.3% of total and the three percentages summed to 107.5%,
  under a row explicitly labelled “Sum of all variance components”.
  Replaced with a balanced two-way random-effects model – sigma^2case =
  (MScase - MSerror)/k, sigma^2method = (MSmethod - MSerror)/n,
  sigma^2error = MSerror – fitted on the cases measured by every method,
  with that number reported and any negative estimate truncated at zero
  and disclosed.
- **The intraclass correlation was not computed by the route the output
  claimed.** The table reported ICC(2,1) absolute agreement; the
  calculation did not match that definition. Now computed with
  [`psych::ICC`](https://rdrr.io/pkg/psych/man/ICC.html), with the
  consistency form reported alongside absolute agreement – the two
  differ exactly when there is a systematic offset between methods,
  which is the case worth seeing.
- **Reliability rows were labelled with a statistic that had not
  necessarily been computed.** Five fallback paths return the mean
  Spearman correlation, and that value was printed under the ICC heading
  and graded against ICC reliability cut-offs. The label now names the
  statistic actually used.
- **The per-case coefficient of variation had two definitions on one
  screen.** The table computed it from the regional columns alone while
  the interpretation folded in the reference measurement, so a single
  run could read “Mean CV = 23.19 / High variability”, “moderate (mean
  CV = 20%)” and “ADEQUATE SAMPLING” together. Excluding the reference
  section also made a systematic under-read invisible: a 30% under-read
  appeared as 1.2% variability. One definition is now shared by the
  table and the narrative, and it includes the reference measurement
  when one exists.
- **Paired t-tests aborted the analysis when the difference vector had
  zero variance.** `t.test(paired = TRUE)` errors with “data are
  essentially constant”, which is routine when scores are binned to
  whole percentages and every case shows the same offset. It was
  unguarded in four places.
- **The correlation power calculation counted rows with a missing
  reference measurement.** Using the length of the reference column
  rather than the number of complete pairs made `se_z = 1/sqrt(n - 3)`
  too small, so every reported power was inflated and every required
  sample size understated.

### Added

- **`waterfall`: three new display options.**`showCategoryLabels` prints
  the response category above each bar, `showSpiderLabels` puts the
  patient ID at the end of each spider line, and `annotationVars` draws
  covariate tracks beneath the bars. The annotation-track figure design
  is credited in code to Jamovi-TrialPlots by highwindmx (LGPL); this is
  an independent implementation.
- **`diagnosticmeta`: a prediction interval for a future study**, shown
  as a note on the bivariate table with a matching prediction region on
  the SROC plot. The pooled estimate and its confidence interval
  describe how well the *average* is known and say nothing about
  consistency across studies; the interval is built from the same
  quantity `mada` uses for its prediction region, so note and plot
  agree. A heterogeneity warning accompanies it.
- **`ihcheterogeneity`: relative bias** reported alongside the per-case
  coefficient of variation.
- **`R/recist_engine.R`**, an internal lesion-level RECIST v1.1
  assessment engine covering target lesion selection and validation,
  target sums, new-lesion detection, non-target assessment, overall
  visit response, confirmation and best overall response. All of it is
  internal and unexported, and no shipped analysis calls it yet; it is
  infrastructure for the lesion-level analyses described in the
  `waterfall` documentation as coming in a future release.

### Changed

- **`waterfall` is now titled “Treatment Response: Patient-Level
  Burden”**, with the description rewritten to state explicitly that
  this is *not* a RECIST v1.1 implementation: because the analysis never
  sees individual lesions it cannot sum target lesions, detect new
  lesions, judge non-target progression, or apply the four-week
  confirmation rule. The summary table is retitled “Response Categories
  (threshold-based, not full RECIST v1.1)” and the menu subtitle changed
  from “Waterfall Plot, Spider Plot” to “One burden value per patient or
  visit”.
- **`swimmerplot`: “Export Timeline Data” and “Export Summary
  Statistics” changed from `type: Output` to `type: Table`.** An
  `Output` result item writes a single computed column back into the
  dataset and must be bound to a matching `type: Output` option – there
  was none, and the backend called `setState()` rather than
  `setRowNums()`/`setValues()`. Neither payload is a per-row column
  anyway: one is a multi-column frame, the other is one row per metric.
- **`diagnosticmeta`: performance claims in the interpretation text are
  now qualified by the confidence interval.** A pooled sensitivity of
  90.4% with a 95% CI of 71-97% had been reported as “excellent … will
  detect 90 out of 100 patients”. The previously unlabelled p-value
  column on the sensitivity and specificity rows is now named for what
  it tests – the Wald test of the logit intercepts (H0: sensitivity =
  50%, H0: false-positive rate = 50%), which is trivially significant
  for any usable test.
- **`ihcheterogeneity`: multiplicity is disclosed** for the up to five
  unadjusted paired comparisons, and a statistically significant
  sampling bias must now also exceed 5% of the reference mean before it
  vetoes the adequacy verdict – 5% being the “Minimal (\<5%)” band the
  sampling-bias table already uses for clinical impact.

### Removed

- **`waterfall`: post-hoc statistical power reporting.** Observed power
  is a re-expression of the p-value and restates the test result rather
  than informing it (Hoenig & Heisey 2001); users planning a study are
  pointed to the Group-Sequential Design & Sample Size analysis instead.

### Note

- The lesion-level RECIST analyses that consume the new engine are still
  in development and are not part of this module; only the internal
  engine ships here.
- The review pass carried out this release also covered analyses in
  `meddecide`. **No file shipped in this module was affected by that
  work.**

## OncoPath 1.0.2 (2026-08-03)

### Fixed

- **Analysis variables were required arguments of the R function.** An
  option with no default in its jamovi definition compiles to a bare
  parameter, so calling the analysis from R without it failed with
  `argument "X" is missing, with no default` before the analysis’s own
  validation could produce a usable message. Now defaulting to `NULL`:
  `diagnosticmeta` (`study`, `true_positives`, `false_positives`,
  `true_negatives`, `false_negatives`), `ihcheterogeneity` (`biopsy1`)
  and `waterfall` (`patientID`, `responseVar`). Behaviour in the jamovi
  GUI is unchanged; no statistical method was altered.

### Note

- The pre-release review pass carried out this release covered the
  survival-family and diagnostic-decision analyses (`jsurvival`,
  `meddecide`) and a package-wide
  [`format()`](https://rdrr.io/r/base/format.html) namespace fix in the
  umbrella package. **No analysis shipped here was changed** – none of
  the affected files is distributed to this module.

### Added

- **Automated GitHub release (`.github/workflows/release.yaml`).** A
  push to the default branch touching `DESCRIPTION` or
  `jamovi/0000.yaml` cross-checks the two version strings, refuses to
  proceed if they disagree, and – if the tag does not already exist –
  tags `v<version>` and publishes a release whose notes are the matching
  section of this file.

## OncoPath 1.0.0 (2026-07-13)

### jamovi library readiness

- Aligned all four analysis versions and the module manifest at 1.0.0.
- Removed the unfinished clinical-preset and orphaned stage-migration
  code.
- Reduced references and dependencies to the analyses that actually
  ship.
- Replaced the misleading HSROC label with the implemented Holling
  proportional-hazards SROC model and corrected its parameter
  descriptions.
- Honored estimator and confidence-level selections in auxiliary
  `metafor` models, with finite-value guards for zero-cell studies.
- Hardened validation/error rendering and translation-ready message
  assembly.

## OncoPath 0.0.47 (2026-07-05)

### Changes

- Declared `data.table`, `htmltools`, `psych`, and `stringr` (used via
  `::` but previously undeclared) so they install reliably with the
  module.

## OncoPath 0.0.46 (2026-07-04)

This release rolls up all changes from 0.0.33 through 0.0.46
(intermediate versions 0.0.38.1, 0.0.43, and 0.0.45). The headline
themes are a security/robustness hardening pass ahead of a
jamovi-library refactor (HTML/XSS escaping of user-supplied text and
error messages across every analysis, removal of an unreliable
variable-name mangling helper), migration of the Swimmer Plot to a
serialization-safe notices mechanism, a new suite of exported
stage-migration utility functions, new bundled example datasets, and an
upgrade of the module’s minimum jamovi app and tooling requirements.

### Security & Robustness

#### HTML/XSS Hardening (all analyses)

- **Diagnostic Test Meta-Analysis** (`diagnosticmeta`):
  - Wrapped error messages with
    [`htmltools::htmlEscape()`](https://rstudio.github.io/htmltools/reference/htmlEscape.html)
    in all five `tryCatch` handlers that write table notes: bivariate,
    HSROC, heterogeneity, meta-regression, and publication-bias analyses
  - Escaped the user-supplied meta-regression covariate label
    (`safe_covariate_label`) before it is written into the
    meta-regression results table
  - Escaped user-supplied study names in the zero-cell-correction
    warning note and HTML disclosure (`safe_studies_note`,
    `safe_studies_html`)
- **Swimmer Plot** (`swimmerplot`):
  - Escaped the best-response category in interpretation and
    manuscript-summary text
  - Escaped user-derived example values in the “Data Type Mismatch” and
    “Date Format Detected” guidance panels, and the detected date-format
    string
  - Escaped validation and analysis error messages before HTML
    interpolation
- **Treatment Response Analysis** (`waterfall`):
  - Escaped missing/available column names in the data-validation
    message
  - Escaped patient IDs lacking a baseline measurement, and the printed
    data-frame rows for invalid tumor-shrinkage and
    unusually-large-growth warnings
  - Replaced a bare `stop(plain_message)` with
    `jmvcore::reject("{}", code = NULL, plain_message)`
- **IHC Heterogeneity Analysis** (`ihcheterogeneity`):
  - Escaped the `spatial_id` variable name in the “not found in data”
    error message

#### Variable-name Handling Bug Fix

- **`diagnosticmeta`**: removed the `.escapeVar()` helper, which mangled
  column names containing spaces or punctuation
  (e.g. `Study Name (2020)` became `Study_Name_2020_`) and then used the
  mangled string as a `self$data[[...]]` key, silently returning `NULL`
  and breaking the analysis. Study/TP/FP/FN/TN variables now use their
  raw option values as lookup keys.
- **`diagnosticmeta`**: narrowed package imports from `@import mada` /
  `@import metafor` to `@importFrom mada reitsma phm` and
  `@importFrom metafor rma`, and set `dontrun: true` on the analysis
  example.

#### Output Cleanup

- Removed emoji from all HTML output panels
  (welcome/about/interpretation/glossary/plot-explanation panels, notice
  icons, and the Swimmer Plot clinical-event glyph mapping) across
  `diagnosticmeta`, `swimmerplot`, `waterfall`, and `ihcheterogeneity`,
  and replaced `%` with the word “percent” in `waterfall` and
  `ihcheterogeneity` option descriptions.

### Enhanced Existing Modules

#### Swimmer Plot (`swimmerplot`) – Notices Migration

- **NEW output** `notices` (type `Preformatted`, title “Important
  Information”) with `clearWith` on `patientID`, `startTime`, `endTime`,
  `responseVar`, `censorVar`, and `timeUnit`
- Added `.noticeList`, `.addNotice()`, and `.renderNotices()` helpers
  that render plain-text notices via the Preformatted item, avoiding
  both the
  [`jmvcore::Notice`](https://rdrr.io/pkg/jmvcore/man/Analysis.html)
  serialization error and HTML in notice content
- Re-enabled the small-sample-size `STRONG_WARNING` (n \< 10 patients),
  which was previously commented out to avoid serialization errors
- Emit an `ERROR` notice when required variables (Patient ID, Start
  Time, End Time) are missing
- Reset the notice list at the top of `.run()` to prevent accumulation
  across runs

### New Stage Migration Utility Functions

Four new R source files add an exported `stagemigration_*` helper suite
(with man pages and `STAGEMIGRATION_CONSTANTS`) supporting
staging-system comparison and validation: - **Discrimination**:
`stagemigration_calculateConcordance`,
`stagemigration_bootstrapConcordance`,
`stagemigration_competingRisksDiscrimination` - **Competing risks &
survival**: `stagemigration_competingRisksAnalysis`,
`stagemigration_calculateRMST`, `stagemigration_cutpointAnalysis` -
**Data validation & quality**: `stagemigration_validateData`,
`stagemigration_validateCovariates`,
`stagemigration_validateStagingVars`,
`stagemigration_createEventBinary`, `stagemigration_convertLabelled`,
`stagemigration_detectOutliers`, `stagemigration_dataQualityReport`,
`stagemigration_checkSampleSize` - **Safe execution & formulas**:
`stagemigration_safeAtomic`, `stagemigration_safeExecute`,
`stagemigration_buildFormula`, `stagemigration_escapeVar`

#### Shared Survival-Formula Helpers (`R/utils.R`)

- Added `.asSurvivalFormula()`, which wraps
  [`jmvcore::asFormula`](https://rdrr.io/pkg/jmvcore/man/asFormula.html)
  with an extended function allow-list for survival/Cox/Fine-Gray
  formula paths under jamovi 2.7.27’s hardened parser
- Added `.buildSurvivalFormula()`, `.escapeVariableNames()`,
  `load_required_package()`, the `%notin%` / `%!in%` operators, and a
  `print.sensSpecTable` S3 method

### New Example Datasets

- **NEW** `R/data.R` documents five bundled datasets:
  `diagnostic_studies`, `histopathology`, `swimmerplot_sample`,
  `waterfall_percentage_basic`, and `waterfall_raw_longitudinal`
- **NEW** `.rda` files: `diagnostic_studies` (5 studies with
  `study_name`, `tp`, `fp`, `fn`, `tn`), `swimmerplot_sample`,
  `waterfall_percentage_basic`, and `waterfall_raw_longitudinal`
- **NEW** jamovi `.omv` versions under `inst/extdata/`:
  `swimmerplot_sample.omv`, `waterfall_percentage_basic.omv`,
  `waterfall_raw_longitudinal.omv`

### Dependencies

- Added `Imports`: `cluster`, `cmprsk`, `haven`, `maxstat`, `survRM2`
  (supporting the new competing-risks, RMST, cutpoint, and labelled-data
  utilities)
- Added `Depends: R (>= 3.5.0)`

### Package Infrastructure

- Bumped version 0.0.33 -\> 0.0.46 (rolling up 0.0.38.1, 0.0.43, 0.0.45)
- Raised `minApp` from 1.6.0 to 2.7.27 to align with jamovi’s hardened
  `as.formula` allow-list
- Migrated roxygen configuration from `RoxygenNote: 7.3.3` to
  `Config/roxygen2/version: 8.0.0`
- De-bracketed the `BugReports` URL in DESCRIPTION
- Added module audit report
  `docs/audit/MODULE_AUDIT_REPORT_20260514-1844.md`

------------------------------------------------------------------------

## OncoPath 0.0.32.64 (2025-12-31)

### Major New Features

#### Stage Migration Analysis Tools

- **NEW**: Comprehensive suite of statistical helper functions for stage
  migration analysis
- Advanced discrimination and reclassification metrics for comparing
  staging systems
- Designed for cancer staging research and prognostic model evaluation
- Supports survival analysis with Cox proportional hazards models

#### Advanced Discrimination Metrics

- **Concordance Index (C-index)**: Paired comparison of staging system
  discrimination
- **Bootstrap Validation**: Robust C-index comparison accounting for
  data correlation
  - Configurable bootstrap replicates (default: 200)
  - Correlation-aware variance estimation for dependent staging systems
  - Automatic convergence handling and error recovery
- **Confidence Intervals**: Both analytical and bootstrap-based 95% CI
  estimation
- **Statistical Testing**: Two-sided hypothesis testing for C-index
  improvement

#### Reclassification Metrics

- **Net Reclassification Improvement (NRI)**:
  - Time-dependent NRI calculation at multiple time points
  - Separate event and non-event reclassification statistics
  - Risk category-based patient stratification (tertiles by default)
  - Variance estimation with confidence intervals and p-values
- **Integrated Discrimination Improvement (IDI)**:
  - Discrimination slope comparison between staging systems
  - Bootstrap validation option for robust inference
  - Separate discrimination for events and non-events
  - Direct probability-based assessment

#### Model Comparison Statistics

- **Information Criteria**: AIC and BIC for both staging systems with
  improvement metrics
- **Likelihood Ratio Tests**:
  - Combined model testing for incremental value
  - Individual model likelihood ratio statistics
  - Chi-square test statistics with degrees of freedom and p-values
- **Linear Trend Analysis**:
  - Wald tests for ordinal staging progression
  - Automatic handling of categorical and ordinal stage variables
  - Separate trend tests for old and new staging systems

#### Pseudo R^2 Measures

- **Multiple Pseudo R^2 Variants**:
  - **McFadden R^2**: Log-likelihood ratio measure
  - **Adjusted McFadden R^2**: Penalized for model complexity
  - **Cox-Snell R^2**: Exponential transformation approach
  - **Nagelkerke R^2**: Normalized Cox-Snell (0-1 range)
  - **Royston R^2**: Placeholder for future implementation
- All measures calculated for both staging systems with improvement
  deltas
- Robust handling of edge cases (zero log-likelihoods, division by zero)

### Technical Improvements

#### Statistical Robustness

- **Correlation-Aware Variance Estimation**:
  - Spearman correlation coefficient for linear predictor correlation
  - Covariance adjustment for paired C-index comparisons
  - Conservative variance bounds (non-negative constraint)
- **Bootstrap Methods for Correlated Data**:
  - Stratified sampling preserving event/non-event ratios
  - Percentile-based confidence intervals
  - Automatic outlier detection and removal
  - Progress checkpoint callbacks for long-running analyses

#### Error Handling and Validation

- Comprehensive try-catch blocks throughout all functions
- Graceful degradation with informative error messages
- Automatic handling of:
  - Model convergence failures in bootstrap samples
  - Zero cells in contingency tables
  - Insufficient sample sizes
  - Missing or invalid data
- Validation of minimum sample requirements for reliable inference

#### Flexible Staging System Support

- **Categorical Staging**: Nominal categories without ordering
  assumptions
- **Ordinal Staging**: Ordered stages with linear trend analysis
- **Mixed Systems**: Comparison between different staging paradigms
- Automatic detection of stage levels and appropriate statistical tests
- Support for varying numbers of stages between old and new systems

### Dependencies

#### Updated Imports

- Enhanced `survival` package utilization for Cox models and concordance
- Extended `Hmisc` usage for survival correlation metrics
  (`rcorrp.cens`)
- `boot` package integration for bootstrap confidence intervals
- Comprehensive `stats` imports for statistical distributions and tests

### Internal Improvements

- Modular helper function architecture for maintainability
- Consistent naming conventions (`stagemigration_*` prefix)
- Progress callback support for computationally intensive operations
- Null coalescing operator (`%||%`) for default parameter handling
- Safe mathematical operations with bounds checking

### Use Cases

These stage migration tools are designed for: - **Cancer Research**:
Evaluating new TNM staging editions (e.g., AJCC 7th vs. 8th edition) -
**Prognostic Models**: Comparing traditional staging with molecular or
imaging-based classifiers - **Clinical Guidelines**: Evidence-based
assessment of staging system updates - **Meta-Research**: Systematic
evaluation of staging system performance across studies - **Quality
Improvement**: Hospital-level assessment of staging accuracy and
clinical impact

------------------------------------------------------------------------

## OncoPath 0.0.32 (2025-10-09)

### Documentation Improvements

#### README.Rmd

- **NEW**: Created comprehensive README.Rmd with detailed module
  description
- Enhanced feature descriptions with emojis for better readability
- Added detailed installation instructions (3 methods)
- Included quick start examples for both swimmer and waterfall plots
- Added comprehensive use cases section (Clinical Research, Pathology
  Research, Publication Support)
- Expanded acknowledgements section with gratitude to package developers
- Integrated with ClinicoPath ecosystem documentation

#### Documentation Website

- All documentation now available at:
  <https://www.serdarbalci.com/OncoPath/>
- Direct links to swimmer plot and waterfall plot guides
- Clear integration with main ClinicoPath documentation hub

#### Vignette Additions

- **NEW**: Added 9 comprehensive vignettes for enhanced documentation
- **Clinical Heatmap**: `clinicalheatmap_comprehensive.Rmd` - Clinical
  heatmap visualization
- **Digital Pathology Suite** (4 files):
  - `digital_pathology_chatgpt.md` - AI-generated pathology analysis
    guide
  - `digital_pathology_claude.md` - Comprehensive digital pathology
    documentation
  - `digital_pathology_gemini.md` - Alternative AI perspective on
    digital pathology
  - `digital-pathology-analysis-suite.md` - Complete digital pathology
    analysis overview
- **Texture Analysis**: `HARALICK_TESTING_GUIDE.md` - Haralick texture
  feature analysis testing
- **Agreement Analysis** (3 files):
  - `COMBINED_USUBUTUN_GUIDE.md` - Combined Usubutun plot guide
  - `USUBUTUN_ENHANCED_TEST_GUIDE.md` - Enhanced testing procedures
  - `USUBUTUN_TEST_GUIDE.md` - Standard testing guide for agreement
    visualization
- **Oncoplot**: `ggoncoplot_documentation.md` - Genomic alteration
  visualization documentation

#### Function Documentation

- Added waterfall plot legacy documentation: `09-waterfall-legacy.Rmd`
- Function-specific vignette: `06-function-waterfall.Rmd` - Detailed
  waterfall function guide

### Features Summary

#### Patient Follow-Up Plots

- **Swimmer Plot Analysis**: Timeline visualization with ggswim
  integration
- **Waterfall Plot Analysis**: RECIST criteria treatment response
  analysis
- Complete support for clinical trial reporting and oncological research

#### Pathology Analysis Tools

- **IHC Heterogeneity Analysis**: Immunohistochemistry marker analysis
- **Diagnostic Test Meta-Analysis**: Bivariate meta-analysis with HSROC

------------------------------------------------------------------------

## OncoPath 0.0.31.84 (2025-10-03)

### Major New Features

#### Diagnostic Test Meta-Analysis for Pathology

- **NEW**: Comprehensive diagnostic test accuracy meta-analysis module
- Bivariate random-effects meta-analysis using the Reitsma method
- Hierarchical Summary ROC (HSROC) curve analysis
- Meta-regression capabilities for exploring heterogeneity
- Publication bias assessment with funnel plots
- Support for multiple estimation methods (REML, ML, Fixed Effects,
  etc.)
- Forest plots for sensitivity and specificity
- SROC plots with confidence regions
- Designed specifically for:
  - AI/ML algorithm validation in pathology
  - Biomarker diagnostic accuracy synthesis
  - Systematic reviews of diagnostic tests

#### IHC Heterogeneity Analysis

- **NEW**: Statistical analysis of immunohistochemistry marker
  heterogeneity
- Multi-marker evaluation capabilities
- Robust statistical methods for heterogeneity assessment
- Specialized tools for pathology biomarker research

### Enhancements

#### Treatment Response Analysis (Waterfall Plot)

- Improved RECIST criteria implementation
- Enhanced visualization options
- Better handling of longitudinal data

#### Swimmer Plot

- Continued integration improvements with ggswim package
- Enhanced data validation
- Better error handling and user feedback

### Dependencies

#### New Package Dependencies

- `mada`: Meta-analysis of diagnostic accuracy studies
- `metafor`: Advanced meta-analysis and meta-regression
- `pROC`: ROC curve analysis
- `survival` & `survminer`: Survival analysis support
- `boot`: Bootstrap methods
- `dcurves`: Decision curve analysis
- `Hmisc`: Statistical utilities
- `rms`: Regression modeling strategies
- `timeROC`: Time-dependent ROC curves
- `tidyr`: Data tidying operations

### Bug Fixes

- Fixed menu organization for diagnostic meta-analysis
- Improved variable name handling with special characters
- Enhanced error messages and user guidance

### Internal Changes

- Updated NAMESPACE with new imports
- Reorganized menu structure for better discoverability
- Added comprehensive validation for meta-analysis inputs
- Improved handling of zero cells in diagnostic data

------------------------------------------------------------------------

## OncoPath 0.0.31.69 (Previous Version)

### Features

- Swimmer Plot Analysis with ggswim integration
- Waterfall Plot Analysis with RECIST criteria
- Treatment Response Visualization
- Patient Timeline Tracking

### Initial Release Features

- Comprehensive patient follow-up visualization tools
- RECIST criteria analysis
- Clinical event tracking
- Publication-ready visualizations
