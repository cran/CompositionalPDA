alfa.nb <- function(xnew, x, ina, a, trans = "alfa", type = "gaussian"){

  if ( !is.matrix(xnew) )  xnew <- t( as.matrix(xnew) )
  nu <- dim(xnew)[1]
  la <- length(a)
  mat <- matrix(nrow = nu, ncol = la)
  colnames(mat) <- paste("a=", a, sep = "")
  if (la > 1) {
    if ( min(x) == 0  |  min(xnew) == 0 )  a <- a[a > 0]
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

  for ( i in 1:la ) {
    y <- transform(x, a[i])
    ynew <- transform(xnew, a[i])
    mat[, i] <- nb(ynew, y, ina)$est
  }

  mat
}
