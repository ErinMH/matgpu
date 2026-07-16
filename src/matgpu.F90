    subroutine inv1_gpu(n,n2,a1,a1_inv)
          use cudafor
    use cusolverDn
    use cublas


        implicit none
        integer :: n,n2
      
        real(8)  :: A(n, n)
        real(8)   :: A_inv(n, n)
        real(8) :: a1(n2),a1_inv(n2)
        
        ! Local variables
        integer :: lda, lwork, info,stat
        real(8), device, allocatable :: d_A(:, :), d_I(:, :)
        real(8), device, allocatable :: d_work(:)
        integer, device, allocatable :: d_ipiv(:)
        integer :: i,j
        integer, device :: d_info
        type(cusolverDnHandle) :: handle
        
        lda = n

            A = reshape(a1,[n, n])

        ! 1. Initialize cuSolver
        stat=cusolverDnCreate(handle)
        
        ! 2. Allocate and initialize device arrays (Copying Host-to-Device omitted for brevity)
        allocate(d_A(n, n))
        allocate(d_I(n, n))
        allocate(d_ipiv(n))
        
        d_A = A
        d_I = 0.0d0
        do i = 1, n
            d_I(i, i) = 1.0d0
        end do
        
        ! 3. Query cuSolver workspace size
        info =cusolverDnDgetrf_bufferSize(handle, n, n, d_A, lda, lwork)
        allocate(d_work(lwork))
        
        ! 4. LU Factorization of A
        info =cusolverDnDgetrf(handle, n, n, d_A, lda, d_work, d_ipiv, d_info)
        if (info .ne. 0) print *, "LU Factorization failed with info: ", info
        
        ! 5. Solve A_inv * A = Identity to get the inverse
        info = cusolverDnDgetrs(handle, CUBLAS_OP_N, n, n, d_A, n, d_ipiv, d_I, n, d_info)
        if (info .ne. 0) print *, "Triangular solve failed with info: ", info
        
        ! 6. Return the inverted matrix
        A_inv = d_I
        a1_inv = reshape(A_inv,[n2])




        ! 7. Clean up
        deallocate(d_A, d_I, d_ipiv, d_work)
        stat=cusolverDnDestroy(handle)
    end subroutine inv1_gpu

  

subroutine matmult1(m1,k1,n1,M,K,N,A1,A2,A3)
    use cublas
    implicit none

    ! Matrix dimensions: A (M x K), B (K x N), C (M x N)
    integer :: M,N,K,m1,n1,k1
    real(8) :: A1(m1),A2(k1),A3(n1)

    ! Host (CPU) arrays
    real(8) :: h_A(M, K), h_B(K, N), h_C(M, N)
    
    ! Device (GPU) arrays with the "device" attribute
    real(8), device :: d_A(M, K), d_B(K, N), d_C(M, N)

    ! Parameters for GEMM
    real(8) :: alpha = 1.0_8
    real(8) :: beta  = 0.0_8
    integer :: i, j

    ! 1. Initialize host matrices with sample data
!    h_A = reshape([1.0, 4.0, 2.0, 5.0, 3.0, 6.0], [M, K])
!    h_B = reshape([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0], [K, N])
    !    h_C = 0.0_8
    h_A = reshape(A1,[M,K])
    h_B = reshape(A2,[K,N])
    h_C = reshape(A3,[M,N])


    ! 2. Copy data from Host to Device
    d_A = h_A
    d_B = h_B
    d_C = h_C

    ! 3. Execute cuBLAS DGEMM
    ! 'N', 'N' means no transposition for A and B matrices
    call cublasDgemm('N', 'N', M, N, K, alpha, d_A, M, d_B, K, beta, d_C, M)

    ! 4. Copy resulting matrix back to Host
    h_C = d_C



    A3 = reshape(h_C,[k1])
    
  end subroutine matmult1
  
    
