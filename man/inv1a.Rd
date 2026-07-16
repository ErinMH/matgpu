\name{inv1a}
\alias{inv1a}

\title{
A Matrix Inverse Function which uses NVIDIA GPU
}
\description{
This function calls the program which completes a matrix inverses
on the NVIDIA GPU.
}
\usage{
inv1a(x)
}
\arguments{
  \item{x}{
This is an n x n matrix to be inverted
}
}

\value{
\item{za}{inverted matrix}
}
\author{
Erin Hodgess erinm.hodgess@gmail.com
}


\examples{
## The function is currently defined as
function (x) 
{
    nr1 <- nrow(x)
    nc1 <- ncol(x)
    if (nr1 != nc1) 
        stop("must be a square matrix")
    nr2 <- nr1^2
    x.v <- as.vector(x)
    y.v <- numeric(length = nr2)
    zz <- .Fortran("inv1_gpu", as.integer(nr1), as.integer(nr2), 
        as.double(x.v), as.double(y.v))
    za <- matrix(unlist(zz[[4]]), byrow = FALSE, nrow = nr1, 
        ncol = nc1)
    return(za)
  }
}

 \keyword{array }
