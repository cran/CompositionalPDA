\name{cv.alfanb}
\alias{cv.alfanb}
\title{
Cross-validation for the naive Bayes classifiers for compositional data using the \eqn{\alpha}-transformation
}

\description{
Cross-validation for the naive Bayes classifiers for compositional data using the \eqn{\alpha}-transformation.
}

\usage{
cv.alfanb(x, ina, a = seq(-1, 1, by = 0.1), trans = "alfa", type = "gaussian",
folds = NULL, nfolds = 10, stratified = TRUE)
}
\arguments{
\item{x}{
A matrix with the available data, the predictor variables.
}
\item{ina}{
A vector of data. The response variable, which is categorical (factor is acceptable).
}
\item{a}{
The value of \eqn{\alpha} for the \eqn{\alpha}-transformation.
This can be a vector of values or a single number.
}
\item{trans}{
The transformation to apply, "alfa", "bc", "ait", or "chi".
}
\item{type}{
The type of naive Bayes, "gaussian", "cauchy" or "laplace".
}
\item{folds}{
A list with the indices of the folds.
}
\item{nfolds}{
The number of folds to be used. This is taken into consideration only if "folds" is NULL.
}
\item{stratified}{
Do you want the folds to be selected using stratified random sampling? This preserves the analogy of the samples of each group.
Make this TRUE if you wish.
}
}

\details{
This function estimates the performance of the naive Bayes classifier for each value of \eqn{\alpha}
of the \eqn{\alpha}-transformation.
}

\value{
A list including:
\item{crit}{
A vector whose length is equal to the number of k and is the accuracy metric for each k.
For the classification case it is the percentage of correct classification.
}
}

\references{
Friedman J., Hastie T. and Tibshirani R. (2017). The elements of statistical learning.
New York: Springer.

Greenacre, M. (2024). The chiPower transformation: a valid alternative to logratio transformations
in compositional data analysis: Advances in Data Analysis and Classification, 18(3): 769--796.

Clarotto L., Allard D. and Menafoglio A. (2022). A new class of
\eqn{\alpha}-transformations for the spatial analysis of Compositional
Data. Spatial Statistics, 47.

Tsagris M.T., Preston S. and Wood A.T.A. (2011). A data-based power transformation for
compositional data.
In Proceedings of the 4th Compositional Data Analysis Workshop, Girona, Spain.
https://arxiv.org/pdf/1106.1451.pdf

Greenacre, M. (2009). Power transformations in correspondence analysis.
Computational Statistics & Data Analysis, 53(8): 3107-3116.
}

\author{
Michail Tsagris.

R implementation and documentation: Michail Tsagris \email{mtsagris@uoc.gr}.
}

%\note{
%%  ~~further notes~~
%}

\seealso{
\code{ \link{alfa.nb}, \link{cv.alfarda}
}
}

\examples{
x <- as.matrix(iris[, 1:3])
x <- x / rowSums(x)
mod <- cv.alfanb(x, ina = iris[, 5], a = c(0, 0.1, 0.2) )
}

