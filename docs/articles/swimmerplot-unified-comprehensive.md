# Swimmer Plot: Patient Timelines, Response and Follow-up

## What a Swimmer Plot Is For

A swimmer plot draws one horizontal lane per patient, from the start to
the end of their time on study, so a reader can see at once who stayed
on treatment, for how long, and what happened along the way. In jamovi
the analysis is under **OncoPath → Patient Follow-Up Plots → Swimmer
Plot**; in R it is
[`swimmerplot()`](https://www.serdarbalci.com/OncoPath/reference/swimmerplot.md).

Besides the plot, the analysis reports:

- the objective response rate (ORR, CR + PR) and disease control rate
  (DCR, CR + PR + SD) with exact (Clopper-Pearson) 95% confidence
  intervals, over every patient in the analysis;
- median follow-up: the reverse Kaplan-Meier estimate (Schemper and
  Smith 1996) when you supply a censoring status, otherwise the plain
  median of the observed durations, labeled as such;
- person-time by best response, a milestone summary and an event-marker
  summary.

The swimmer plot is descriptive. Response rates are only as good as the
response categories you supply, and person-time split by best response
is biased by construction (a patient must live long enough to be
assessed as a responder).

## The Example Data

`swimmerplot_sample` is a synthetic dataset of 20 patients. Times are in
months from the start of treatment.

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`OncoPath`](https://www.serdarbalci.com/OncoPath/)`)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``swimmerplot_sample``, package ``=`` ``"OncoPath"``)`\
[`head`](https://rdrr.io/r/utils/head.html)`(``swimmerplot_sample``, ``4``)`\
`#>   PatientID StartTime EndTime Response Surgery TreatmentStart ResponseAssessment Progression       EventType EventTime`\
`#> 1     PT001         0      24       CR       1              2                  6          NA Treatment Start         2`\
`#> 2     PT002         0      18       PR       2              3                  6          12 Treatment Start         3`\
`#> 3     PT003         0      22       SD       1              2                  6          16 Treatment Start         2`\
`#> 4     PT004         0      15       PD       3              4                  8          10 Treatment Start         4`

The **Swimmer Plot Analysis** workbook in jamovi’s **Open → Data Library
→ OncoPath** has two saved setups. The first uses four milestone columns
and observed follow-up. The second assigns event type and event time and
selects **Yes/TRUE = event, No/FALSE = censored** for the supplied
synthetic Yes/No status. Open either analysis in the results panel to
inspect its choices.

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
`res``$``advancedMetrics``$``asDF``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"metric_name"``, ``"metric_value"``, ``"confidence_interval"``)``]`

With these data the analysis reports 5 CR, 6 PR, 6 SD and 3 PD among 20
patients:

                                                                                metric_name
    "median_followup"  Median Follow-up Time (observed durations; no censoring information)
    "iqr"                                          Interquartile Range (observed durations)
    "person_time"                                                   Total Study Person-Time
    "followup_density"                                                    Follow-up Density
    "orr"                                                     Objective Response Rate (ORR)
    "dcr"                                                        Disease Control Rate (DCR)
                       metric_value confidence_interval
    "median_followup"        19.500                <NA>
    "iqr"                     7.500                <NA>
    "person_time"           391.000                <NA>
    "followup_density"        5.115                <NA>
    "orr"                    55.000         31.5 - 76.9
    "dcr"                    85.000         62.1 - 96.8

ORR and DCR are shown only when **every** response value is a RECIST
category (CR, PR, SD, PD or NE; “complete/partial remission” are read as
CR/PR). A coding such as Response / Stable / Progression withholds them,
and a notice names the value that could not be read. “NA” or “N/A”
written as text counts as no recorded response. When a patient has
different responses on different rows, the category used is the best
response recorded up to the first PD; it carries no confirmation of
CR/PR and no minimum duration for SD, and the output says so. A
patient-level best response repeated on each of the patient’s rows is
used as it is.

## Milestones and Events

Up to five milestone variables can be added; each holds the time (or
date) at which that milestone happened for each patient. The milestone
name defaults to the variable’s own name.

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
`  milestone4Name ``=`` ``"Progression"``,         milestone4Date ``=`` ``"Progression"`\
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
censoring is independent of the terminal event. Use a status whose event
definition matches the end of follow-up; progression or treatment
completion is not interchangeable with death in an overall-survival
follow-up analysis. For multiple rows, patient duration spans the
earliest start to the latest end, including gaps; so gaps are part of
follow-up. The person-time table merges overlapping intervals and
excludes gaps. The patient’s latest episode end must have a recorded
status for reverse Kaplan–Meier follow-up and status arrows. If multiple
rows share that end, a recorded event takes precedence. When status is
unknown there, the timeline remains visible.

How the status column is read is set with `censorCoding`:

| `censorCoding` | Reads |
|----|----|
| `"auto"` (default) | numeric 0/1 (1 = event) and the words alive/censored/dead/event |
| `"yes_event"` / `"yes_censored"` | Yes/TRUE = event, or Yes/TRUE = censored |
| `"one_event_01"` / `"one_censored"` | 0/1 with 1 = event, or 1 = censored |
| `"two_event"` / `"one_event"` | 1/2 with 2 = event, or 1 = event |

Yes/No, TRUE/FALSE and 1/2 columns are never read in a guessed
direction: until you choose a coding, no arrows are drawn. Words such as
“Completed”, “Progressed” or “Active” describe treatment or disease, not
follow-up status; recode such a column first. Every reading is stated in
a notice.

`swimmerplot_sample` has no status column. The example below adds one
for illustration only (1 = died, 0 = alive at the data cutoff):

\
`sw`` ``<-`` ``swimmerplot_sample`\
`sw``$``Status`` ``<-`` `[`as.integer`](https://rdrr.io/r/base/integer.html)`(``sw``$``PatientID`` `[`%in%`](https://rdrr.io/r/base/match.html)` `[`c`](https://rdrr.io/r/base/c.html)`(``"PT003"``, ``"PT004"``, ``"PT010"``, ``"PT011"``, ``"PT015"``, ``"PT019"``)``)`\
\
`res_cens`` ``<-`` `[`swimmerplot`](https://www.serdarbalci.com/OncoPath/reference/swimmerplot.md)`(`\
`  data        ``=`` ``sw``,`\
`  patientID   ``=`` ``"PatientID"``,`\
`  startTime   ``=`` ``"StartTime"``,`\
`  endTime     ``=`` ``"EndTime"``,`\
`  responseVar ``=`` ``"Response"``,`\
`  censorVar   ``=`` ``"Status"``          ``# 0/1, read automatically with 1 = event`\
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
  independent patient groups; the plot, follow-up and response rates are
  still reported.
- Rows without a start or end time are left out, and a notice lists the
  responses and censoring values they carried. An ongoing treatment line
  needs the data cutoff as its end time.
- `timeType = "datetime"` reads start, end, milestone and event-time
  columns as dates, using `dateFormat` (for example `"ymd"`); `timeUnit`
  then sets the unit the durations are shown in.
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
  not identifiable from event times alone; the output labels the value
  as **median observed time to event**.
- `showGlossary`, `showCopyReady` and `showAbout` add a glossary,
  paste-ready sentences and a description of the method;
  `exportTimeline` and `exportSummary` add exportable tables.

## Reference

Schemper M, Smith TL. A note on quantifying follow-up in studies of
failure time. *Control Clin Trials*. 1996;17(4):343-346.
