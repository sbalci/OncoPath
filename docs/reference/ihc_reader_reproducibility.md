# Synthetic IHC Reader Reproducibility Dataset

Three fictional readers score 180 specimens from 90 fictional patients
for the `pathagreement` independent-reader workflows. Numeric scores,
ordinal grades, and binary calls illustrate clinical-cutoff
disagreement, reader-specific accuracy, missing observations,
indeterminate calls, and repeated specimens clustered by patient.

## Usage

``` r
ihc_reader_reproducibility
```

## Format

A data frame with 180 rows and 12 variables:

- case_id:

  Unique fictional specimen identifier

- patient_id:

  Fictional patient identifier (two specimens per patient)

- reference:

  Reference classification: Absent or Present

- score1, score2, score3:

  Numeric scores between 0 and 100, including missing readings

- grade1, grade2, grade3:

  Ordered grades: Absent, Weak, Moderate, Strong (cutoffs at 25, 50, and
  75)

- call1, call2, call3:

  Binary calls (Negative below 50, Positive at or above 50) plus
  Indeterminate and missing readings

## Source

Synthetic data generated for the ClinicoPath project.
