cv.alfanb <- function(x, ina, a = seq(-1, 1, by = 0.1), trans = "alfa", type = "gaussian",
               folds = NULL, nfolds = 10, stratified = TRUE) {

  ina <- as.numeric(ina)
  if ( is.null(folds) ) {
    folds <- CompositionalPDA::makefolds(ina, nfolds = nfolds, stratified = stratified)
  }
  nfolds <- length(folds)
  la <- length(a)
  mat <- numeric(la)
  names(mat) <- paste("a=", a, sep = "")
  if ( la > 1 ) {
    if ( min(x) == 0 )  a <- a[a > 0]
  }

  if ( trans == "alfa" ) {
    transform <- CompositionalPDA::alfa  ## apply the alpha-transformation
  } else if ( trans == "ait" ) {
    transform <- CompositionalPDA::ait  ## apply the ait transformation
  } else if ( trans == "bc" ) {
    transform <- CompositionalPDA::bc  ## apply the BC ransformation
  } else if ( trans == "chi" ) {
    transform <- CompositionalPDA::chi  ## apply the chi transformation
  }

  if ( type == "gaussian" ) {
    nb <- Rfast::gaussian.nb
  } else if ( type == "cauchy" ) {
    nb <- Rfast2::cauchy.nb
  } else if ( type == "laplace" ) {
    nb <- Rfast2::laplace.nb
  }

  for ( j in 1:la ) {
    y <- transform(x, a[j])
    crit <- numeric(nfolds)

    for (i in 1:nfolds) {
      inatrain <- ina[ -folds[[ i ]] ]
      ytrain <- y[-folds[[ i ]], ]
      inatest <- ina[ folds[[ i ]] ]
      ytest <- y[folds[[ i ]], ]
      est <- nb(xnew = ytest, x = ytrain, ina = inatrain)$est
      crit[i] <- mean(est == inatest)
    }
    mat[j] <- mean(crit)
  }

  mat
}
