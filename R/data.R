#' Diagnostic Studies Sample Dataset
#'
#' Five synthetic diagnostic accuracy studies (2x2 tables) for the
#' \code{diagnosticmeta} analysis. Five studies are too few for heterogeneity
#' or meta-regression; use \code{diagnosticmeta_test_categorical} for those.
#'
#' @format A data frame with 5 rows and 5 variables:
#' \describe{
#'   \item{study_name}{Study identifier}
#'   \item{tp}{Number of true positive results}
#'   \item{fp}{Number of false positive results}
#'   \item{fn}{Number of false negative results}
#'   \item{tn}{Number of true negative results}
#' }
#' @source Synthetic data generated for the ClinicoPath project.
"diagnostic_studies"

#' Histopathology Sample Dataset
#'
#' A general-purpose synthetic clinicopathological data frame (250 cases,
#' 38 variables) from the ClinicoPath project. No OncoPath analysis uses it;
#' it is included as a frame for exploring jamovi. The \code{Name} column holds
#' invented first names, several logical columns are coded with Turkish
#' TRUE/FALSE strings, and the column "Golden Standart" keeps its original
#' spelling.
#'
#' @format A data frame with 250 rows and 38 variables.
#' @source Simulated example data from the ClinicoPath project.
"histopathology"

#' Swimmer Plot Sample Dataset
#'
#' Twenty synthetic patients for the \code{swimmerplot} analysis. Times are in
#' months from the start of treatment. The data have no censoring status column.
#'
#' @format A data frame with 20 rows and 10 variables:
#' \describe{
#'   \item{PatientID}{Patient identifier, PT001 to PT020}
#'   \item{StartTime}{Start of follow-up (months; 0 for every patient)}
#'   \item{EndTime}{End of follow-up (months, 11 to 28)}
#'   \item{Response}{Best response: CR, PR, SD or PD}
#'   \item{Surgery}{Time of surgery (months)}
#'   \item{TreatmentStart}{Time treatment started (months)}
#'   \item{ResponseAssessment}{Time of the response assessment (months)}
#'   \item{Progression}{Time of progression (months); NA if none}
#'   \item{EventType}{Name of a clinical event ("Treatment Start")}
#'   \item{EventTime}{Time of that event (months)}
#' }
#' @source Synthetic data generated for the ClinicoPath project.
"swimmerplot_sample"

#' Waterfall Plot Percentage Basic Dataset
#'
#' Twenty synthetic patients for the \code{waterfall} analysis with
#' percentage input: one row per patient.
#'
#' @format A data frame with 20 rows and 3 variables:
#' \describe{
#'   \item{PatientID}{Patient identifier, PT01 to PT20}
#'   \item{Response}{Best percent change in tumor burden from baseline
#'     (negative = shrinkage; -100 = complete disappearance)}
#'   \item{Treatment}{Treatment arm: Drug A or Drug B (10 patients each)}
#' }
#' @source Synthetic data generated for the ClinicoPath project.
"waterfall_percentage_basic"

#' Waterfall Plot Raw Longitudinal Dataset
#'
#' Fifteen synthetic patients for the \code{waterfall} analysis with raw
#' input and the spider plot: one row per patient per visit. The jamovi workbook
#' \code{waterfall_raw_longitudinal.omv} uses a different synthetic series.
#' With raw measurements in millimeters, the R dataset has 11 responders
#' among 15 patients and the workbook has 12 among 15.
#'
#' @format A data frame with 60 rows and 3 variables:
#' \describe{
#'   \item{PatientID}{Patient identifier, PT01 to PT15}
#'   \item{Time}{Visit time in months (0 = baseline, then 2, 4 and 6)}
#'   \item{Measurement}{Tumor burden at that visit, in mm (for example a sum
#'     of diameters), 0 to 90}
#' }
#' @source Synthetic data generated for the ClinicoPath project
#'   (\code{data-raw/waterfall_comprehensive_test_data.R}).
"waterfall_raw_longitudinal"

#' Synthetic IHC Reader Reproducibility Dataset
#'
#' Three fictional readers score 180 specimens from 90 fictional patients for
#' the \code{pathagreement} independent-reader workflows. Numeric scores,
#' ordinal grades, and binary calls illustrate clinical-cutoff disagreement,
#' reader-specific accuracy, missing observations, indeterminate calls, and
#' repeated specimens clustered by patient.
#'
#' @format A data frame with 180 rows and 12 variables:
#' \describe{
#'   \item{case_id}{Unique fictional specimen identifier}
#'   \item{patient_id}{Fictional patient identifier (two specimens per patient)}
#'   \item{reference}{Reference classification: Absent or Present}
#'   \item{score1, score2, score3}{Numeric scores between 0 and 100, including missing readings}
#'   \item{grade1, grade2, grade3}{Ordered grades: Absent, Weak, Moderate, Strong (cutoffs at 25, 50, and 75)}
#'   \item{call1, call2, call3}{Binary calls (Negative below 50, Positive at or above 50) plus Indeterminate and missing readings}
#' }
#' @source Synthetic data generated for the ClinicoPath project.
"ihc_reader_reproducibility"

#' Pathology Interrater Diagnostic Style Clustering Dataset
#'
#' Eighty synthetic endometrial pathology cases rated by twelve pathologists
#' (\code{A} through \code{L}) plus an expert reference diagnosis for the
#' \code{pathagreement} analysis (Fleiss' and Conger's kappa, Krippendorff's
#' alpha, consensus scoring, and Usubutun diagnostic style clustering).
#'
#' @format A data frame with 80 rows and 14 variables:
#' \describe{
#'   \item{Case_ID}{Case identifier, EIN_001 to EIN_080}
#'   \item{Reference}{Ordered reference diagnosis: Benign, EIN, or Adenocarcinoma}
#'   \item{A, B, C, D, E, F, G, H, I, J, K, L}{Ordered diagnostic ratings from twelve pathologists}
#' }
#' @source Synthetic data generated for the ClinicoPath project.
"pathagreement_clustering"
