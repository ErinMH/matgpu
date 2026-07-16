multi1a <-
function(x,y) {
nr1 <- nrow(x)
nc1 <- ncol(x)
nr2 <- nrow(y)
nc2 <- ncol(y)
if(nc1!=nr2)stop("non conformable matrices")
nr3 <- nr1
nc3 <- nc2
bn1 <- nr1 * nc1
bn2 <- nr2 * nc2
bn3 <- nr3 * nc3
x.v <- as.vector(x)
y.v <- as.vector(y)
z.v <- numeric(length=bn3)
zz <- .Fortran("matmult1",as.integer(bn1),as.integer(bn2),as.integer(bn3),as.integer(nr1),as.integer(nr2),as.integer(nc3),as.double(x.v),as.double(y.v),as.double(z.v))
za <- matrix(unlist(zz[[9]]),byrow=FALSE,nrow=nr3,ncol=nc3)
return(za)
}
