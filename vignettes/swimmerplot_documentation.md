# Swimmer Plot Analysis Documentation

Open **Data Library → OncoPath → Swimmer Plot Analysis**. Use the first analysis for
milestones and the second for event markers, status arrows and a manuscript example.
The synthetic timelines cover 20 patients. Times are in months from observation start.

For **Raw values**, use one time unit for starts, ends, milestones and events.
If an R factor carries numeric `values` metadata, the stored values determine the
times. Check the warning when labels differ. For example, codes 1 through 6
labelled 11 through 16 represent times 1 through 6. Convert the column to the
intended numeric times before analysis if the labels represent the true times.

| Check | Setting | Expected result |
| --- | --- | --- |
| Observed duration | Leave `censorVar` empty | Median 19.5 months, 391 person-months |
| Potential follow-up | Set `censorVar` to `FollowUpStatus` and `censorCoding` to `yes_event` | Reverse Kaplan–Meier median 23 months (95% CI 20 to upper limit not reached) |
| Ambiguous direction | Return `censorCoding` to `auto` while keeping the Yes/No column | Prompt to choose the coding, no arrows, observed median 19.5 months |
| Event markers | Assign `EventType` and `EventTime` with `showEventMarkers` on | 20 treatment starts, independent of the six terminal events |

Use a time unit suited to the duration. With numeric values, the unit labels the data.
With date input, it determines the conversion. For example, observation from January 1 to
January 2, 2025 spans one day, or about 0.00274 years.

## Feature Summary

The Swimmer Plot analysis draws one lane per patient with the `ggswim` package, from each patient's start to end time, colored by response, with optional milestones, event markers and status arrows for censored patients. It reports the objective response rate (ORR) and disease control rate (DCR) with exact confidence intervals over every patient in the analysis, median follow-up (reverse Kaplan-Meier when a readable censoring status is supplied, otherwise the plain median of observed durations, labeled as such), person-time by best response, milestone and event-marker summaries, and Fisher's exact tests of ORR and DCR between patient groups.

For multiple episodes, the status comes from the latest endpoint. A missing status at
that endpoint excludes the patient from the reverse Kaplan–Meier calculation and leaves
the lane without a status arrow. An earlier episode does not establish status at the later
end time. The Data Library example illustrates both observed and reverse Kaplan–Meier
follow-up.

## Feature Details

The table maps each feature from the user interface to the underlying R functions. UI labels are the titles shown in jamovi.

| Feature | YAML Argument (`.a.yaml`) | UI Label (`.u.yaml`) | Results Section (`.r.yaml`) | R Function (`.b.R`) |
| --- | --- | --- | --- | --- |
| **Top-Level Variable Roles** | | | | |
| Patient ID | `patientID` | Patient ID (required) | all outputs | `.validateAndProcessData`, `.summarizeByPatient` |
| Start time | `startTime` | Start Time (required) | all outputs | `.validateAndProcessData`, `.calculateFollowUp` |
| End time | `endTime` | End Time (required) | all outputs | `.validateAndProcessData`, `.calculateFollowUp` |
| Response | `responseVar` | Response/Status Variable (optional) | `plot`, `summary`, `personTimeTable`, `advancedMetrics`, `groupComparisonTest`, `interpretation`, `timelineData`, `summaryData`, `copyReadyReport` | `.getBestResponse`, `.normalizeResponses`, `.responseRates`, `.calculateSummaryStats` |
| Censoring status | `censorVar` | Censoring/Event Status (optional) | `plot` (status arrows), `advancedMetrics`, `copyReadyReport`, `notices` | `.censorCoding`, `.processOngoingStatus`, `.calculateMedianFollowUp` |
| Censoring coding | `censorCoding` | Censoring coding | `notices`, `plot`, `advancedMetrics`, `copyReadyReport` | `.censorCoding`, `.censorCodingNotice` |
| Grouping variable | `groupVar` | Grouping Variable (optional) | `groupComparisonTest`, `notices` | `.updateGroupComparisonTests` |
| Milestone 1-5 time | `milestone1Date` ... `milestone5Date` | Milestone 1 Date ... Milestone 5 Date | `plot`, `milestoneTable`, `notices` | `.processMilestones`, `.updateMilestoneTable` |
| Event type | `eventVar` | Event Type Variable | `plot`, `eventMarkerTable`, `notices` | `.processEventMarkers` |
| Event time | `eventTimeVar` | Event Time Variable | `plot`, `eventMarkerTable`, `notices` | `.processEventMarkers` |
| Sort by variable | `sortVariable` | Sort by Variable (optional) | `plot`, `timelineData`, `notices` | `.applySorting` |
| **Time Processing** | | | | |
| Time input type | `timeType` | Time input type | all outputs | `.validateAndProcessData`, `.parseDatesWithClinicalContext` |
| Date format | `dateFormat` | Date format in data | all outputs | `.parseDatesWithClinicalContext`, `.parseCustomReferenceDate` |
| Time unit | `timeUnit` | Time unit | all outputs | `.validateAndProcessData`, `.calculateFollowUp`, `.mergeIntervalsAndSum` |
| Time display | `timeDisplay` | Time display mode | `plot`, `timelineData`, `notices`, and summary/metrics tables | `.validateAndProcessData`, `.processMilestones`, `.processEventMarkers` |
| **Milestones & Events** | | | | |
| Maximum milestones | `maxMilestones` | Maximum milestones | `plot`, `milestoneTable`, `notices` | `.processMilestones` |
| Milestone 1-5 name | `milestone1Name` ... `milestone5Name` | Milestone 1 name ... Milestone 5 name | `plot`, `milestoneTable`, `notices` | `.processMilestones` |
| Event markers | `showEventMarkers` | Event markers | `plot`, `eventMarkerTable` | `.processEventMarkers`, `.updateEventMarkerTable` |
| **Visualization** | | | | |
| Lane width | `laneWidth` | Lane width | `plot` | `.createGgswimPlot` |
| Marker size | `markerSize` | Marker size | `plot` | `.createGgswimPlot` |
| Plot theme | `plotTheme` | Plot theme | `plot` | `.createGgswimPlot` |
| Color palette | `colorPalette` | Color palette | `plot`, `notices` | `.createGgswimPlot` |
| Legend | `showLegend` | Legend | `plot` | `.createGgswimPlot` |
| Reference lines | `referenceLines` | Reference lines | `plot`, `notices` | `.addReferenceLines` |
| Custom reference time | `customReferenceTime` | Custom reference time | `plot` | `.addReferenceLines` |
| Custom reference date | `customReferenceDate` | Custom reference date | `plot`, `notices` | `.addReferenceLines`, `.parseCustomReferenceDate` |
| Sort order | `sortOrder` | Sort order | `plot`, `timelineData`, `notices` | `.applySorting` |
| **Analysis Options** | | | | |
| Clinical interpretation | `showInterpretation` | Clinical interpretation | `interpretation` | `.generateClinicalInterpretation`, `.generateInterpretationOutput` |
| Person-time analysis | `personTimeAnalysis` | Person-time analysis | `personTimeTable`, `advancedMetrics`, `interpretation`, `copyReadyReport` | `.updatePersonTimeTable`, `.updateAdvancedMetrics` |
| Response analysis | `responseAnalysis` | Response analysis | `summary`, `personTimeTable`, `advancedMetrics`, `groupComparisonTest`, `interpretation`, `summaryData`, `copyReadyReport` | `.calculateSummaryStats`, `.updateAdvancedMetrics`, `.updateGroupComparisonTests` |
| Clinical glossary | `showGlossary` | Clinical glossary | `clinicalGlossary` | `.generateClinicalGlossary` |
| Copy-ready manuscript text | `showCopyReady` | Copy-ready manuscript text | `copyReadyReport` | `.generateCopyReadyReport` |
| About | `showAbout` | About this analysis | `aboutAnalysis` | `.generateAboutAnalysis` |
| **Export** | | | | |
| Timeline data | `exportTimeline` | Timeline data | `timelineData`, `exportInfo` | `.updateExportData` |
| Summary statistics | `exportSummary` | Summary statistics | `summaryData`, `exportInfo` | `.updateExportData` |

## Notes on Behavior

- ORR and DCR are computed over every patient in the analysis; patients recorded as NE or with no response count as non-responders. They are withheld when any response value is not CR, PR, SD, PD or NE.
- When a patient has different responses on different rows, the category used is the best response recorded up to and including the first PD, unconfirmed; a value repeated on each of a patient's rows is used as it is.
- Rows with a missing or unreadable patient ID, start or end time are excluded, and the notices explain the exclusions.
- A grouping variable whose value differs between a patient's rows skips the group comparison only, with a notice.
