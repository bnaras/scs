## Fork-only CI helper (bnaras/scs ci-oldmac). No scs: R's own eigen() on a
## complex Hermitian matrix, which calls LAPACK zheev (src/modules/lapack/Lapack.c,
## La_rs_cmplx), the routine the scs crash is in.
cat("BLAS:", extSoftVersion()[["BLAS"]], "\n")
set.seed(1)
A <- matrix(complex(real = rnorm(9), imaginary = rnorm(9)), 3)
H <- A + Conj(t(A))
cat("Hermitian:", isSymmetric(H), "\n")
e <- eigen(H, symmetric = TRUE)
print(e$values)
cat("eigen survived\n")
