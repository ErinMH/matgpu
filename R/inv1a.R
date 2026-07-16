inv1a <-
function(x) {
nr1 <- nrow(x)
nc1 <- ncol(x)
if(nr1!=nc1)stop("must be a square matrix")
nr2 <- nr1**2
x.v <- as.vector(x)
y.v <- numeric(length=nr2)
zz <- .Fortran("inv1_gpu",as.integer(nr1),as.integer(nr2),as.double(x.v),as.double(y.v))
za <- matrix(unlist(zz[[4]]),byrow=FALSE,nrow=nr1,ncol=nc1)
return(za)
}
