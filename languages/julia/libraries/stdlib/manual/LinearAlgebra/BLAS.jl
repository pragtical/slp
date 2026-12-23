using LinearAlgebra.BLAS

"""
Set the number of threads the BLAS library should use equal to n::Integer.
"""
set_num_threads(n::Integer)::Any

"""
Set the number of threads the BLAS library should use equal to n::Integer.
"""
set_num_threads(::Nothing)::Any

"""
Get the number of threads the BLAS library is using.
"""
get_num_threads()::Any

"""
Overwrite X with c*X + s*Y and Y with -conj(s)*X + c*Y for the first n elements of array X with stride incx and first n elements of array Y with stride incy. Returns X and Y.
"""
rot!(n, X, incx, Y, incy, c, s)::Any

"""
Overwrite X with a*X for the first n elements of array X with stride incx. Returns X.
"""
scal!(n, a, X, incx)::Any

"""
Overwrite X with a*X for the first n elements of array X with stride incx. Returns X.
"""
scal!(a, X)::Any

"""
Return X scaled by a for the first n elements of array X with stride incx.
"""
scal(n, a, X, incx)::Any

"""
Return X scaled by a for the first n elements of array X with stride incx.
"""
scal(a, X)::Any

"""
Copy n elements of array X with stride incx to array Y with stride incy. Returns Y.
"""
blascopy!(n, X, incx, Y, incy)::Any

"""
Dot product of two vectors consisting of n elements of array X with stride incx and n elements of array Y with stride incy.
"""
dot(n, X, incx, Y, incy)::Any

"""
Dot function for two complex vectors consisting of n elements of array X with stride incx and n elements of array Y with stride incy.
"""
dotu(n, X, incx, Y, incy)::Any

"""
Dot function for two complex vectors, consisting of n elements of array X with stride incx and n elements of array U with stride incy, conjugating the first vector.
"""
dotc(n, X, incx, U, incy)::Any

"""
2-norm of a vector consisting of n elements of array X with stride incx.
"""
nrm2(n, X, incx)::Any

"""
Sum of the magnitudes of the first n elements of array X with stride incx.
"""
asum(n, X, incx)::Any

"""
Find the index of the element of dx with the maximum absolute value. n is the length of dx, and incx is the stride. If n and incx are not provided, they assume default values of n=length(dx) and incx=stride1(dx).
"""
iamax(n, dx, incx)::Any

"""
Find the index of the element of dx with the maximum absolute value. n is the length of dx, and incx is the stride. If n and incx are not provided, they assume default values of n=length(dx) and incx=stride1(dx).
"""
iamax(dx)::Any

"""
Update the vector y as alpha*A*x + beta*y or alpha*A'x + beta*y according to tA. alpha and beta are scalars. Return the updated y.
"""
gemv!(tA, alpha, A, x, beta, y)::Any

"""
Return alpha*A*x or alpha*A'x according to tA. alpha is a scalar.
"""
gemv(tA, alpha, A, x)::Any

"""
Return A*x or A'x according to tA.
"""
gemv(tA, A, x)::Any

"""
Update vector y as alpha*A*x + beta*y or alpha*A'*x + beta*y according to trans. The matrix A is a general band matrix of dimension m by size(A,2) with kl sub-diagonals and ku super-diagonals. alpha and beta are scalars. Return the updated y.
"""
gbmv!(trans, m, kl, ku, alpha, A, x, beta, y)::Any

"""
Return alpha*A*x or alpha*A'*x according to trans. The matrix A is a general band matrix of dimension m by size(A,2) with kl sub-diagonals and ku super-diagonals, and alpha is a scalar.
"""
gbmv(trans, m, kl, ku, alpha, A, x)::Any

"""
Update the vector y as alpha*A*x + beta*y. A is assumed to be Hermitian. Only the ul triangle of A is used. alpha and beta are scalars. Return the updated y.
"""
hemv!(ul, alpha, A, x, beta, y)::Any

"""
Return alpha*A*x. A is assumed to be Hermitian. Only the ul triangle of A is used. alpha is a scalar.
"""
hemv(ul, alpha, A, x)::Any

"""
Return A*x. A is assumed to be Hermitian. Only the ul triangle of A is used.
"""
hemv(ul, A, x)::Any

"""
Update vector y as α*A*x + β*y, where A is a Hermitian matrix provided in packed format AP.
"""
hpmv!(uplo, α, AP, x, β, y)::Any

"""
Update the vector y as alpha*A*x + beta*y. A is assumed to be symmetric. Only the ul triangle of A is used. alpha and beta are scalars. Return the updated y.
"""
symv!(ul, alpha, A, x, beta, y)::Any

"""
Return alpha*A*x. A is assumed to be symmetric. Only the ul triangle of A is used. alpha is a scalar.
"""
symv(ul, alpha, A, x)::Any

"""
Return A*x. A is assumed to be symmetric. Only the ul triangle of A is used.
"""
symv(ul, A, x)::Any

"""
Update vector y as alpha*A*x + beta*y where A is a symmetric band matrix of order size(A,2) with k super-diagonals stored in the argument A. The storage layout for A is described the reference BLAS module, level-2 BLAS at https://www.netlib.org/lapack/explore-html/. Only the uplo triangle of A is used.
"""
sbmv!(uplo, k, alpha, A, x, beta, y)::Any

"""
Return alpha*A*x where A is a symmetric band matrix of order size(A,2) with k super-diagonals stored in the argument A. Only the uplo triangle of A is used.
"""
sbmv(uplo, k, alpha, A, x)::Any

"""
Return A*x where A is a symmetric band matrix of order size(A,2) with k super-diagonals stored in the argument A. Only the uplo triangle of A is used.
"""
sbmv(uplo, k, A, x)::Any

"""
Update vector y as α*A*x + β*y, where A is a symmetric matrix provided in packed format AP.
"""
spmv!(uplo, α, AP, x, β, y)::Any

"""
Return op(A)*b, where op is determined by tA. Only the ul triangle of A is used. dA determines if the diagonal values are read or are assumed to be all ones. The multiplication occurs in-place on b.
"""
trmv!(ul, tA, dA, A, b)::Any

"""
Return op(A)*b, where op is determined by tA. Only the ul triangle of A is used. dA determines if the diagonal values are read or are assumed to be all ones.
"""
trmv(ul, tA, dA, A, b)::Any

"""
Overwrite b with the solution to A*x = b or one of the other two variants determined by tA and ul. dA determines if the diagonal values are read or are assumed to be all ones. Return the updated b.
"""
trsv!(ul, tA, dA, A, b)::Any

"""
Return the solution to A*x = b or one of the other two variants determined by tA and ul. dA determines if the diagonal values are read or are assumed to be all ones.
"""
trsv(ul, tA, dA, A, b)::Any

"""
Rank-1 update of the matrix A with vectors x and y as alpha*x*y' + A.
"""
ger!(alpha, x, y, A)::Any

"""
Rank-1 update of the matrix A with vectors x and y as alpha*x*transpose(y) + A.
"""
geru!(alpha, x, y, A)::Any

"""
Methods for complex arrays only. Rank-1 update of the Hermitian matrix A with vector x as alpha*x*x' + A. uplo controls which triangle of A is updated. Returns A.
"""
her!(uplo, alpha, x, A)::Any

"""
Rank-1 update of the symmetric matrix A with vector x as alpha*x*transpose(x) + A. uplo controls which triangle of A is updated. Returns A.
"""
syr!(uplo, alpha, x, A)::Any

"""
Update matrix A as A+α*x*x', where A is a symmetric matrix provided in packed format AP and x is a vector.
"""
spr!(uplo, α, x, AP)::Any

"""
Update the lower or upper triangular part specified by uplo of C as alpha*A*B + beta*C or the other variants according to tA and tB. Return the updated C.
"""
gemmt!(uplo, tA, tB, alpha, A, B, beta, C)::Any

"""
Return the lower or upper triangular part specified by uplo of A*B or the other three variants according to tA and tB.
"""
gemmt(uplo, tA, tB, alpha, A, B)::Any

"""
Return the lower or upper triangular part specified by uplo of A*B or the other three variants according to tA and tB.
"""
gemmt(uplo, tA, tB, A, B)::Any

"""
Update C as alpha*A*B + beta*C or the other three variants according to tA and tB. Return the updated C.
"""
gemm!(tA, tB, alpha, A, B, beta, C)::Any

"""
Return alpha*A*B or the other three variants according to tA and tB.
"""
gemm(tA, tB, alpha, A, B)::Any

"""
Return A*B or the other three variants according to tA and tB.
"""
gemm(tA, tB, A, B)::Any

"""
Update C as alpha*A*B + beta*C or alpha*B*A + beta*C according to side. A is assumed to be symmetric. Only the ul triangle of A is used. Return the updated C.
"""
symm!(side, ul, alpha, A, B, beta, C)::Any

"""
Return alpha*A*B or alpha*B*A according to side. A is assumed to be symmetric. Only the ul triangle of A is used.
"""
symm(side, ul, alpha, A, B)::Any

"""
Return A*B or B*A according to side. A is assumed to be symmetric. Only the ul triangle of A is used.
"""
symm(side, ul, A, B)::Any

"""
Update C as alpha*A*B + beta*C or alpha*B*A + beta*C according to side. A is assumed to be Hermitian. Only the ul triangle of A is used. Return the updated C.
"""
hemm!(side, ul, alpha, A, B, beta, C)::Any

"""
Return alpha*A*B or alpha*B*A according to side. A is assumed to be Hermitian. Only the ul triangle of A is used.
"""
hemm(side, ul, alpha, A, B)::Any

"""
Return A*B or B*A according to side. A is assumed to be Hermitian. Only the ul triangle of A is used.
"""
hemm(side, ul, A, B)::Any

"""
Rank-k update of the symmetric matrix C as alpha*A*transpose(A) + beta*C or alpha*transpose(A)*A + beta*C according to trans. Only the uplo triangle of C is used. Return C.
"""
syrk!(uplo, trans, alpha, A, beta, C)::Any

"""
Return either the upper triangle or the lower triangle of A, according to uplo, of alpha*A*transpose(A) or alpha*transpose(A)*A, according to trans.
"""
syrk(uplo, trans, alpha, A)::Any

"""
Methods for complex arrays only. Rank-k update of the Hermitian matrix C as alpha*A*A' + beta*C or alpha*A'*A + beta*C according to trans. Only the uplo triangle of C is updated. Returns C.
"""
herk!(uplo, trans, alpha, A, beta, C)::Any

"""
Methods for complex arrays only. Returns the uplo triangle of alpha*A*A' or alpha*A'*A, according to trans.
"""
herk(uplo, trans, alpha, A)::Any

"""
Rank-2k update of the symmetric matrix C as alpha*A*transpose(B) + alpha*B*transpose(A) + beta*C or alpha*transpose(A)*B + alpha*transpose(B)*A + beta*C according to trans. Only the uplo triangle of C is used. Returns C.
"""
syr2k!(uplo, trans, alpha, A, B, beta, C)::Any

"""
Returns the uplo triangle of alpha*A*transpose(B) + alpha*B*transpose(A) or alpha*transpose(A)*B + alpha*transpose(B)*A, according to trans.
"""
syr2k(uplo, trans, alpha, A, B)::Any

"""
Rank-2k update of the Hermitian matrix C as alpha*A*B' + alpha'*B*A' + beta*C or alpha*A'*B + alpha'*B'*A + beta*C according to trans. The scalar beta has to be real. Only the uplo triangle of C is used. Return C.
"""
her2k!(uplo, trans, alpha, A, B, beta, C)::Any

"""
Return the uplo triangle of alpha*A*B' + alpha'*B*A' or alpha*A'*B + alpha'*B'*A, according to trans.
"""
her2k(uplo, trans, alpha, A, B)::Any

"""
Update B as alpha*A*B or one of the other three variants determined by side and tA. Only the ul triangle of A is used. dA determines if the diagonal values are read or are assumed to be all ones. Return the updated B.
"""
trmm!(side, ul, tA, dA, alpha, A, B)::Any

"""
Return alpha*A*B or one of the other three variants determined by side and tA. Only the ul triangle of A is used. dA determines if the diagonal values are read or are assumed to be all ones.
"""
trmm(side, ul, tA, dA, alpha, A, B)::Any

"""
Overwrite B with the solution to A*X = alpha*B or one of the other three variants determined by side and tA. Only the ul triangle of A is used. dA determines if the diagonal values are read or are assumed to be all ones. Returns the updated B.
"""
trsm!(side, ul, tA, dA, alpha, A, B)::Any

"""
Return the solution to A*X = alpha*B or one of the other three variants determined by determined by side and tA. Only the ul triangle of A is used. dA determines if the diagonal values are read or are assumed to be all ones.
"""
trsm(side, ul, tA, dA, alpha, A, B)::Any
