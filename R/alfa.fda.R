################################
#### Flexible discriminant analysis for compositional data using the alpha-transformation
################################
alfa.fda <- function(xnew, x, ina, a, trans = "alfa") {
  xnew <- as.matrix(xnew)
  xnew <- matrix( xnew, ncol = dim(x)[2] )

  if ( trans == "alfa" ) {
    y <- CompositionalPDA::alfa(x, a)  ## apply the alpha-transformation
    ynew <- CompositionalPDA::alfa(xnew, a)
  } else if ( trans == "ait" ) {
    y <- CompositionalPDA::ait(x, a)  ## apply the alpha-transformation
    ynew <- CompositionalPDA::ait(xnew, a)
  } else if ( trans == "bc" ) {
    y <- CompositionalPDA::bc(x, a)  ## apply the alpha-transformation
    ynew <- CompositionalPDA::bc(xnew, a)
  } else if ( trans == "chi" ) {
    y <- CompositionalPDA::chi(x, a)  ## apply the alpha-transformation
    ynew <- CompositionalPDA::chi(xnew, a)
  }

  mod <- mda::fda(ina ~ y)
  est <- predict(mod, ynew)
  list(mod = mod, est = est)
}
