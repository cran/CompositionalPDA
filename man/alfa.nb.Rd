\name{alfa.nb}
\alias{alfa.nb}
\title{
Naive Bayes classifiers for compositional data using the \eqn{\alpha}-transformation
}

\description{
Naive Bayes classifiers for compositional data using the \eqn{\alpha}-transformation.
}

\usage{
alfa.nb(xnew, x, ina, a, trans = "alfa", type = "gaussian")
}
\arguments{
\item{xnew}{
A matrix with the new compositional predictor data whose class you want to predict.
Zeros are allowed.
}
\item{x}{
A matrix with the available compositional predictor data. Zeros are allowed.
}
\item{ina}{
A vector of data. The response variable, which is categorical (factor is acceptable).
}
\item{a}{
This can be a vector of values or a single number.
}
\item{trans}{
The transformation to apply, "alfa", "bc", "ait", or "chi".
}
\item{type}{
The type of naive Bayes, "gaussian", "cauchy" or "laplace".
}
}

\details{
The \eqn{\alpha}-transformation is applied to the compositional and a naive Bayes
classifier is employed.
}

\value{
A matrix with the estimated groups. One column for each value of \eqn{\alpha}.
}

\references{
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

Friedman J., Hastie T. and Tibshirani R. (2017). The elements of statistical learning.
New York: Springer.
}

\author{
Michail Tsagris.

R implementation and documentation: Michail Tsagris \email{mtsagris@uoc.gr}.
}

%\note{
%%  ~~further notes~~
%}

\seealso{
\code{\link{cv.alfanb}, \link{alfa.rda}
}
}

\examples{
x <- as.matrix(iris[, 1:3])
ina <- iris[, 5]
mod <- alfa.nb(x, x, a = c(0, 0.1, 0.2), ina )
}

