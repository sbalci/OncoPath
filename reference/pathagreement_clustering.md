# Pathology Interrater Diagnostic Style Clustering Dataset

Eighty synthetic endometrial pathology cases rated by twelve
pathologists (`A` through `L`) plus an expert reference diagnosis for
the `pathagreement` analysis (Fleiss' and Conger's kappa, Krippendorff's
alpha, consensus scoring, and Usubutun diagnostic style clustering).

## Usage

``` r
pathagreement_clustering
```

## Format

A data frame with 80 rows and 14 variables:

- Case_ID:

  Case identifier, EIN_001 to EIN_080

- Reference:

  Ordered reference diagnosis: Benign, EIN, or Adenocarcinoma

- A, B, C, D, E, F, G, H, I, J, K, L:

  Ordered diagnostic ratings from twelve pathologists

## Source

Synthetic data generated for the ClinicoPath project.
