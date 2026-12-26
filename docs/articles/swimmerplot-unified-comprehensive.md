# Swimmer Plot: Patient Timelines, Response and Follow-up

## What a Swimmer Plot Is For

A swimmer plot shows one lane per patient. Define what each interval
represents before choosing columns. An interval from enrollment to last
contact measures observation time. An interval from first to last dose
measures time on treatment. They answer different questions.

In jamovi, choose **OncoPath → Patient Follow-Up Plots → Swimmer Plot**.
In R, call
[`swimmerplot()`](https://www.serdarbalci.com/OncoPath/reference/swimmerplot.md).

The analysis also reports the following estimates.

- the objective response rate (ORR, CR + PR) and disease control rate
  (DCR, CR + PR + SD) with exact (Clopper-Pearson) 95% confidence
  intervals, over every patient in the analysis.
- median follow-up using reverse Kaplan–Meier (Schemper and Smith 1996)
  when the status coding is usable and the estimate is available.
  Otherwise it reports the median observed duration.
- person-time by best response, a milestone summary and an event-marker
  summary.

The swimmer plot is descriptive. Response rates are only as good as the
response categories you supply, and person-time split by best response
is biased by construction (a patient must live long enough to be
assessed as a responder).

## The Example Data

`swimmerplot_sample` is a synthetic dataset of 20 patients. Times are in
months from the start of observation. `TreatmentStart` records a later
milestone.

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`OncoPath`](https://www.serdarbalci.com/OncoPath/)`)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``swimmerplot_sample``, package ``=`` ``"OncoPath"``)`\
[`head`](https://rdrr.io/r/utils/head.html)`(``swimmerplot_sample``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"PatientID"``, ``"StartTime"``, ``"EndTime"``, ``"Response"``)``]``, ``4``)`\
`#>   PatientID StartTime EndTime Response`\
`#> 1     PT001         0      24       CR`\
`#> 2     PT002         0      18       PR`\
`#> 3     PT003         0      22       SD`\
`#> 4     PT004         0      15       PD`

### Compare the two saved analyses

Open **☰ → Open → Data Library → OncoPath → Swimmer Plot Analysis**.
Save a copy, then select each analysis in the results pane.

1.  In the milestones analysis, open **Analysis & Interpretation →
    Clinical glossary**. In the milestone table, find the nine
    progression records. Their median time of 14 months describes those
    nine records only. The median observed duration across all 20
    patients is 19.5 months.
2.  In the event-marker analysis, inspect **Censoring/Event Status**
    (`FollowUpStatus`) and **Censoring coding** (**Yes/TRUE = event,
    No/FALSE = censored**). Six patients have a terminal event and 14
    are censored. The **Copy-ready manuscript text** gives a reverse
    Kaplan–Meier follow-up estimate of 23 months. The lower 95%
    confidence limit is 20 months. The upper limit was not reached (NR).
3.  Try **Automatic** for these Yes/No values. The notice asks for a
    direction, the arrows disappear and the observed median returns.
    Restore **Yes/TRUE = event**. Neither setting changes the 11
    responses or the 17 patients with disease control.

The `EventType` and `EventTime` columns place treatment-start markers on
the plot. The terminal status at `EndTime` determines censoring. These
are separate inputs.

For **Raw values**, use one time unit for starts, ends, milestones and
events. If an R factor carries numeric `values` metadata, the stored
values determine the times. Check the warning when labels differ. For
example, codes 1 through 6 labelled 11 through 16 represent times 1
through 6. Convert the column to the intended numeric times before
analysis if the labels represent the true times.

## A Basic Swimmer Plot

\
`res`` ``<-`` `[`swimmerplot`](https://www.serdarbalci.com/OncoPath/reference/swimmerplot.md)`(`\
`  data        ``=`` ``swimmerplot_sample``,`\
`  patientID   ``=`` ``"PatientID"``,`\
`  startTime   ``=`` ``"StartTime"``,`\
`  endTime     ``=`` ``"EndTime"``,`\
`  responseVar ``=`` ``"Response"``,`\
`  timeUnit    ``=`` ``"months"`\
`)`\
`res``$``advancedMetrics``$``asDF``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"metric_name"``, ``"metric_value"``, ``"confidence_interval"``)``]`\
`#>                                                                             metric_name`\
`#> "median_followup"  Median Follow-up Time (observed durations; no censoring information)`\
`#> "iqr"                                          Interquartile Range (observed durations)`\
`#> "person_time"                                                   Total Study Person-Time`\
`#> "followup_density"                                                    Follow-up Density`\
`#> "orr"                                                     Objective Response Rate (ORR)`\
`#> "dcr"                                                        Disease Control Rate (DCR)`\
`#>                    metric_value confidence_interval`\
`#> "median_followup"        19.500                <NA>`\
`#> "iqr"                     7.500                <NA>`\
`#> "person_time"           391.000                <NA>`\
`#> "followup_density"        5.115                <NA>`\
`#> "orr"                    55.000         31.5 - 76.9`\
`#> "dcr"                    85.000         62.1 - 96.8`

The 20 patients contribute 391 person-months. Five complete responses
(CR) plus six partial responses (PR) give an ORR of 11/20 or 55% (95% CI
31.5–76.9%). Adding six stable disease (SD) cases gives a DCR of 17/20
or 85% (95% CI 62.1–96.8%). Three patients have progressive disease
(PD). A patient recorded as NE (not evaluable) or with no response
recorded stays in the denominator and contributes to neither numerator.

In a copy, clear the response of one patient with SD. The primary ORR
stays at 11/20 and DCR becomes 16/20. The notice also gives the
response-evaluable subset of 19 patients, with ORR 11/19 and DCR 16/19.
Restricting to known responses does not establish adherence to a trial
protocol. See the per-protocol definition in [ICH E9, section
5.2.2](https://database.ich.org/sites/default/files/E9_Guideline.pdf).

The analysis needs at least one assessed response. It accepts CR, PR,
SD, PD and NE, including synonyms such as “complete remission” and
“partial remission”. An unfamiliar label such as “Response” withholds
both rates. A notice names the unreadable value. “NA” or “N/A” written
as text counts as no recorded response. When a patient has different
responses on different rows, the analysis uses the best response
recorded through the first PD. It does not confirm CR or PR or require a
minimum duration of SD. A patient-level best response repeated on each
of the patient’s rows is used as it is.

## Milestones and Events

Add up to five milestone variables. Each holds the time (or date) at
which that milestone happened for each patient. The milestone name
defaults to the variable’s own name.

\
`res_ms`` ``<-`` `[`swimmerplot`](https://www.serdarbalci.com/OncoPath/reference/swimmerplot.md)`(`\
`  data        ``=`` ``swimmerplot_sample``,`\
`  patientID   ``=`` ``"PatientID"``,`\
`  startTime   ``=`` ``"StartTime"``,`\
`  endTime     ``=`` ``"EndTime"``,`\
`  responseVar ``=`` ``"Response"``,`\
`  milestone1Name ``=`` ``"Surgery"``,             milestone1Date ``=`` ``"Surgery"``,`\
`  milestone2Name ``=`` ``"Treatment start"``,     milestone2Date ``=`` ``"TreatmentStart"``,`\
`  milestone3Name ``=`` ``"Response assessment"``, milestone3Date ``=`` ``"ResponseAssessment"``,`\
`  milestone4Name ``=`` ``"Progression"``,         milestone4Date ``=`` ``"Progression"``,`\
`  showGlossary ``=`` ``TRUE`\
`)`\
`res_ms``$``milestoneTable``$``asDF`\
`#>        milestone_name n_events median_time    time_range`\
`#> 1         Progression        9          14 9 - 18 months`\
`#> 2 Response assessment       20           6  6 - 8 months`\
`#> 3             Surgery       20           2  1 - 3 months`\
`#> 4     Treatment start       20           3  2 - 4 months`

Event markers (`showEventMarkers = TRUE`, with `eventVar` for the event
type and `eventTimeVar` for its time) add a point per event to the
lanes.

## Censoring and Follow-up

Without a censoring status, a lane that ends because follow-up ended
looks the same as one that ends because the event occurred, and median
follow-up can only be the median of the observed durations, which
understates follow-up when events are common. Supply a status column
with `censorVar` to draw status arrows on the patients still at risk and
to estimate follow-up by the reverse Kaplan-Meier method. This assumes
censoring is independent of the terminal event. Match the status to the
endpoint. For overall survival, death is the terminal event. A
progression or treatment-completion date alone cannot determine vital
status.

For multiple rows, patient duration spans the earliest start to the
latest end, including gaps. The person-time table merges overlapping
intervals and excludes gaps. The patient’s latest episode end must have
a recorded status for reverse Kaplan–Meier follow-up and status arrows.
If multiple rows share that end, a recorded event takes precedence. When
status is unknown there, the timeline remains visible.

Use `censorCoding` to specify the meaning of each status.

| `censorCoding` | Reads |
|----|----|
| `"auto"` (default) | numeric 0/1 (1 = event) and the words alive/censored/dead/event |
| `"yes_event"` / `"yes_censored"` | Yes/TRUE = event, or Yes/TRUE = censored |
| `"one_event_01"` / `"one_censored"` | 0/1 with 1 = event, or 1 = censored |
| `"two_event"` / `"one_event"` | 1/2 with 2 = event, or 1 = event |

Choose a direction explicitly for Yes/No, TRUE/FALSE and 1/2 columns,
and for a numeric column containing only zeros or only ones. Until then
the analysis draws no status arrows. Words such as “Completed”,
“Progressed” or “Active” describe treatment or disease. Obtain a
separate endpoint status column. A notice states how the analysis read
the values.

The R dataset omits the workbook’s extra `FollowUpStatus` column.
Recreate its coding as follows.

\
`sw`` ``<-`` ``swimmerplot_sample`\
`event_ids`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"PT003"``, ``"PT004"``, ``"PT010"``, ``"PT011"``, ``"PT015"``, ``"PT019"``)`\
`sw``$``FollowUpStatus`` ``<-`` `[`ifelse`](https://rdrr.io/r/base/ifelse.html)`(``sw``$``PatientID`` `[`%in%`](https://rdrr.io/r/base/match.html)` ``event_ids``, ``"Yes"``, ``"No"``)`\
\
`res_cens`` ``<-`` `[`swimmerplot`](https://www.serdarbalci.com/OncoPath/reference/swimmerplot.md)`(`\
`  data        ``=`` ``sw``,`\
`  patientID   ``=`` ``"PatientID"``,`\
`  startTime   ``=`` ``"StartTime"``,`\
`  endTime     ``=`` ``"EndTime"``,`\
`  responseVar ``=`` ``"Response"``,`\
`  censorVar   ``=`` ``"FollowUpStatus"``,`\
`  censorCoding ``=`` ``"yes_event"``,`\
`  showEventMarkers ``=`` ``TRUE``,`\
`  eventVar ``=`` ``"EventType"``,`\
`  eventTimeVar ``=`` ``"EventTime"``,`\
`  showCopyReady ``=`` ``TRUE`\
`)`\
`res_cens``$``advancedMetrics``$``asDF``[``1``, `[`c`](https://rdrr.io/r/base/c.html)`(``"metric_name"``, ``"metric_value"``, ``"confidence_interval"``)``]`\
`#>                                                    metric_name metric_value`\
`#> "median_followup" Median Follow-up Time (reverse Kaplan-Meier)           23`\
`#>                   confidence_interval`\
`#> "median_followup"          20.00 - NR`

## Groups, Dates and Display

- `groupVar` names one fixed patient-level grouping variable (for
  example the treatment arm) for between-group comparisons. If any
  patient’s episodes carry different groups, the comparison is skipped
  with a notice, because episode-specific treatments cannot define
  independent patient groups. The plot, follow-up and response rates
  remain available.
- Rows without a start or end time are left out, and a notice lists the
  responses and censoring values they carried. An ongoing treatment line
  needs the data cutoff as its end time.
- `timeType = "datetime"` reads start, end, milestone and event-time
  columns as dates, using `dateFormat` (for example `"ymd"`). Choose
  **Days** for short periods. For numeric time input, `timeUnit` labels
  values in their original unit without rescaling them.
- `timeDisplay` switches between time from each patient’s own start
  (`"relative"`) and the original axis (`"absolute"`, either calendar
  dates or raw numeric times).
- `referenceLines` adds the median duration, protocol times
  (3/6/9/12/18/24/36 months) or a custom time (`customReferenceTime`, or
  a calendar date in `customReferenceDate` for an absolute date axis).
- `sortVariable` (smallest value at the top) overrides `sortOrder` when
  set; `laneWidth`, `markerSize`, `plotTheme`, `colorPalette` and
  `showLegend` control the look.
- When all patients have the terminal event (zero censored), reverse
  Kaplan-Meier follow-up is undefined and potential study follow-up is
  not identifiable from event times alone. The metric is labeled “Median
  Follow-up Time (observed durations; reverse Kaplan-Meier not
  estimable)”, and the accompanying note and the copy-ready text call it
  the **median observed time to event**.
- `showGlossary`, `showCopyReady` and `showAbout` add a glossary,
  paste-ready sentences and a description of the method;
  `exportTimeline` and `exportSummary` add exportable tables.

## Reference

Schemper M, Smith TL. [A note on quantifying follow-up in studies of
failure time](https://pubmed.ncbi.nlm.nih.gov/8889347/). *Control Clin
Trials*. 1996;17(4):343-346.
