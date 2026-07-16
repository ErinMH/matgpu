This package uses an NVIDIA GPU for 2 matrix functions; matrix multiplication and matrix inverse.
You need to have a current version of the CUDA drivers, along with the NVIDIA hpc_sdk for the CUDA Fortran
You need to have R configured with --disable=openmp
You need to use R CMD build matgpu
R CMD check matgpu_1.0.tar.gz
R CMD INSTALL matgpu_1.0.tar.gz
In R, use library(matgpu)



