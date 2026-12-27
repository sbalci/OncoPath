# Waterfall Plot Raw Longitudinal Dataset

Fifteen synthetic patients for the `waterfall` analysis with raw input
and the spider plot: one row per patient per visit. The jamovi workbook
`waterfall_raw_longitudinal.omv` uses a different synthetic series. With
raw measurements in millimeters, the R dataset has 11 responders among
15 patients and the workbook has 12 among 15.

## Usage

``` r
waterfall_raw_longitudinal
```

## Format

A data frame with 60 rows and 3 variables:

- PatientID:

  Patient identifier, PT01 to PT15

- Time:

  Visit time in months (0 = baseline, then 2, 4 and 6)

- Measurement:

  Tumor burden at that visit, in mm (for example a sum of diameters), 0
  to 90

## Source

Synthetic data generated for the ClinicoPath project
(`data-raw/waterfall_comprehensive_test_data.R`).
