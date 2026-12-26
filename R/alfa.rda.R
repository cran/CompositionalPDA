################################
#### Regularised discriminant analysis for compositional data using the alpha-transformation
#### Tsagris Michail 7/2015
#### References: Tsagris, M., Preston S. and Wood A.T.A. (2016).
#### Improved classication for compositional data using the alpha-transformation
#### Journal of Classification (To appear)
#### http://arxiv.org/pdf/1506.04976v2.pdf
#### mtsagris@yahoo.gr
################################
alfa.rda <- function(xnew, x, ina, a, trans = "alfa", gam = 1, del = 0) {
  ## xnew is the new compositional observation
  ## x contains the compositional dataait
  ## ina is the grouping variable
  ## a is the value of the alpha
  ## gam is between pooled covariance and diagonal
  ## gam*Spooled+(1-gam)*diagonal
  ## del is between QDA and LDA
  ## del*QDa+(1-del)*LDA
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

  CompositionalPDA::rda(xnew = ynew, x = y, ina = ina, gam = gam, del = del)
}
