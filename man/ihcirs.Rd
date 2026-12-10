\name{ihcirs}
\alias{ihcirs}
\title{IHC Immunoreactive Score (IRS)}
\usage{ihcirs(data, intensity, percent)}
\arguments{
\item{data}{A data frame with one row per scored specimen.}
\item{intensity}{Name of the numeric column containing a single membranous
tumour staining grade: 0 absent, 1 weak, 2 moderate, or 3 strong.}
\item{percent}{Name of the numeric column containing whole percentages
(0--100) of tumour cells with membranous staining.}
}
\description{
Calculates the AQP1 immunoreactive score (IRS) reported by Leoncini et al.
The grade is multiplied by an extent score of 0, 1, 2, 3, or 4 for 0,
1--5, 6--10, 11--50, or 51--100 percent, respectively.
}
\details{
This is not a weighted H-score. Cytoplasmic staining and non-tumour
structures are not counted. The published bins are given as whole
percentages, so the calculator does not round fractional values for the
user. Missing, invalid, and contradictory inputs have no score; a true
negative has grade 0 and extent 0. No diagnostic threshold is applied.
}
\value{A jamovi results object. Use \code{results$scores$asDF} to retrieve
the per-row scores and input checks. In jamovi, enable Save IRS to data
to append the score column.}
\references{Leoncini et al. Histopathology 2026. \doi{10.1111/his.70108}.}
\examples{
d <- data.frame(grade = c(0, 2, 3), positive = c(0, 40, 51))
res <- ihcirs(d, intensity = 'grade', percent = 'positive')
res$scores$asDF
}
