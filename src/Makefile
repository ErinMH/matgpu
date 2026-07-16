FFLAGS = -cuda 
FPICFLAGS = -fpic
FC = nvfortran
CC = nvcc

matgpu.o:  matgpu.F90
	$(FC) -c -fPIC -o matgpu.o matgpu.F90 -cuda -cudalib=cublas,cusolver
	$(FC) -shared -fPIC -o matgpu.so matgpu.o -cuda -cudalib=cublas,cusolver
