using LinearAlgebra

"""
Compute the dot product between two vectors. For complex vectors, the first vector is conjugated.
"""
dot(x, y)::Any

"""
Compute the generalized dot product dot(x, A*y) between two vectors x and y, without storing the intermediate result of A*y. As for the two-argument dot(_,_), this acts recursively. Moreover, for complex vectors, the first vector is conjugated.
"""
dot(x, A, y)::Any

"""
Compute the cross product of two 3-vectors.
"""
cross(x, y)::Any

"""
Overwrite y with x * α + y and return y. If x and y have the same axes, it's equivalent with y .+= x .* a.
"""
axpy!(α, x::AbstractArray, y::AbstractArray)::Any

"""
Overwrite y with x * α + y * β and return y. If x and y have the same axes, it's equivalent with y .= x .* a .+ y .* β.
"""
axpby!(α, x::AbstractArray, β, y::AbstractArray)::Any

"""
Overwrite x with s*y + c*x and y with c*y - conj(s)*x. Returns x and y.
"""
rotate!(x, y, c, s)::Any

"""
Overwrite x with c*x + s*y and y with conj(s)*x - c*y. Returns x and y.
"""
reflect!(x, y, c, s)::Any

"""
Compute a convenient factorization of A, based upon the type of the input matrix. If A is passed as a generic matrix, factorize checks to see if it is symmetric/triangular/etc. To this end, factorize may check every element of A to verify/rule out each property. It will short-circuit as soon as it can rule out symmetry/triangular structure. The return value can be reused for efficient solving of multiple systems. For example: A=factorize(A); x=A\b; y=A\C.
"""
factorize(A)::Any

"""
Construct a lazy matrix with V as its diagonal.
"""
Diagonal(V::AbstractVector)::Any

"""
Constructs an upper (uplo=:U) or lower (uplo=:L) bidiagonal matrix using the given diagonal (dv) and off-diagonal (ev) vectors. The result is of type Bidiagonal and provides efficient specialized linear solvers, but may be converted into a regular matrix with convert(Array, _) (or Array(_) for short). The length of ev must be one less than the length of dv.
"""
Bidiagonal(dv::V, ev::V, uplo::Symbol)::Any

"""
Construct a symmetric tridiagonal matrix from the diagonal (dv) and first sub/super-diagonal (ev), respectively. The result is of type SymTridiagonal and provides efficient specialized eigensolvers, but may be converted into a regular matrix with convert(Array, _) (or Array(_) for short).
"""
SymTridiagonal(dv::V, ev::V)::Any

"""
Construct a tridiagonal matrix from the first subdiagonal, diagonal, and first superdiagonal, respectively. The result is of type Tridiagonal and provides efficient specialized linear solvers, but may be converted into a regular matrix with convert(Array, _) (or Array(_) for short). The lengths of dl and du must be one less than the length of d.
"""
Tridiagonal(dl::V, d::V, du::V)::Any

"""
Construct a Symmetric view of the upper (if uplo = :U) or lower (if uplo = :L) triangle of the matrix A.
"""
Symmetric(A::AbstractMatrix, uplo::Symbol=:U)::Any

"""
Construct a Hermitian view of the upper (if uplo = :U) or lower (if uplo = :L) triangle of the matrix A.
"""
Hermitian(A::AbstractMatrix, uplo::Symbol=:U)::Any

"""
Construct a LowerTriangular view of the matrix A.
"""
LowerTriangular(A::AbstractMatrix)::Any

"""
Construct an UpperTriangular view of the matrix A.
"""
UpperTriangular(A::AbstractMatrix)::Any

"""
Construct a UnitLowerTriangular view of the matrix A. Such a view has the oneunit of the eltype of A on its diagonal.
"""
UnitLowerTriangular(A::AbstractMatrix)::Any

"""
Construct an UnitUpperTriangular view of the matrix A. Such a view has the oneunit of the eltype of A on its diagonal.
"""
UnitUpperTriangular(A::AbstractMatrix)::Any

"""
Construct an UpperHessenberg view of the matrix A. Entries of A below the first subdiagonal are ignored.
"""
UpperHessenberg(A::AbstractMatrix)::Any

"""
Compute the LU factorization of a sparse matrix A.
"""
lu(A::AbstractSparseMatrixCSC; check = true, q = nothing, control = get_umfpack_control())::F::UmfpackLU

"""
Compute the LU factorization of a sparse matrix A, reusing the symbolic factorization of an already existing LU factorization stored in F. Unless reuse_symbolic is set to false, the sparse matrix A must have an identical nonzero pattern as the matrix used to create the LU factorization F, otherwise an error is thrown. If the size of A and F differ, all vectors will be resized accordingly.
"""
lu!(F::UmfpackLU, A::AbstractSparseMatrixCSC; check=true, reuse_symbolic=true, q=nothing)::F::UmfpackLU

"""
Compute the Cholesky factorization of a sparse positive definite matrix A. 
"""
cholesky(A::SparseMatrixCSC; shift = 0.0, check = true, perm = nothing)::CHOLMOD.Factor

"""
Compute the Cholesky ($LL'$) factorization of A, reusing the symbolic factorization F. A must be a SparseMatrixCSC or a Symmetric/ Hermitian view of a SparseMatrixCSC. Note that if A doesn't have the type tag, it must itself be symmetric or Hermitian.
"""
cholesky!(F::CHOLMOD.Factor, A::SparseMatrixCSC; shift = 0.0, check = true)::CHOLMOD.Factor

"""
Get an LDLt Factorization of A + C*C' given an LDLt or LLt factorization F of A.
"""
lowrankupdate(F::CHOLMOD.Factor, C::AbstractArray)::FF::CHOLMOD.Factor

"""
Get an LDLt Factorization of A + C*C' given an LDLt or LLt factorization F of A.
"""
lowrankdowndate(F::CHOLMOD.Factor, C::AbstractArray)::FF::CHOLMOD.Factor

"""
Update an LDLt or LLt Factorization F of A to a factorization of A + C*C'.
"""
lowrankupdate!(F::CHOLMOD.Factor, C::AbstractArray)::Any

"""
Update an LDLt or LLt Factorization F of A to a factorization of A - C*C'.
"""
lowrankdowndate!(F::CHOLMOD.Factor, C::AbstractArray)::Any

"""
Compute the $LDL'$ factorization of a sparse matrix A. 
"""
ldlt(A::SparseMatrixCSC; shift = 0.0, check = true, perm=nothing)::CHOLMOD.Factor

"""
Compute the $LDL'$ factorization of A, reusing the symbolic factorization F. A must be a SparseMatrixCSC or a Symmetric/Hermitian view of a SparseMatrixCSC. Note that if A doesn't have the type tag, it must itself be symmetric or Hermitian.
"""
ldlt!(F::CHOLMOD.Factor, A::SparseMatrixCSC; shift = 0.0, check = true)::CHOLMOD.Factor

"""
Compute the QR factorization of a sparse matrix A. Fill-reducing row and column permutations are used such that F.R = F.Q'*A[F.prow,F.pcol]. The main application of this type is to solve least squares or underdetermined problems with \. The function calls the C library SPQR[ACM933].
"""
qr(A::SparseMatrixCSC; tol=_default_tol(A), ordering=ORDERING_DEFAULT)::QRSparse

"""
qr! is the same as qr when A is a subtype of AbstractMatrix, but saves space by overwriting the input A, instead of creating a copy. An InexactError exception is thrown if the factorization produces a number not representable by the element type of A, e.g. for integer types.
"""
qr!(A, pivot = NoPivot(); blocksize)::Any

"""
Compute the LQ decomposition of A. The decomposition's lower triangular component can be obtained from the LQ object S via S.L, and the orthogonal/unitary component via S.Q, such that A ≈ S.L*S.Q.
"""
lq(A)::S::LQ

"""
Compute the LQ factorization of A, using the input matrix as a workspace. See also lq.
"""
lq!(A)::LQ

"""
Compute the Bunch-Kaufman [Bunch1977] factorization of a symmetric or Hermitian matrix A as P'*U*D*U'*P or P'*L*D*L'*P, depending on which triangle is stored in A, and return a BunchKaufman object. Here, U and L are respectively upper and lower triangular, P is a permutation matrix, and D is block diagonal with 1-by-1 and 2-by-2 blocks. Note that if A is complex symmetric then U' and L' denote the unconjugated transposes, i.e. transpose(U) and transpose(L).
"""
bunchkaufman(A, rook::Bool=false; check = true)::S::BunchKaufman

"""
bunchkaufman! is the same as bunchkaufman, but saves space by overwriting the input A, instead of creating a copy.
"""
bunchkaufman!(A, rook::Bool=false; check = true)::BunchKaufman

"""
Return the eigenvalues of A.
"""
eigvals(A; permute::Bool=true, scale::Bool=true, sortby)::values

"""
Same as eigvals, but saves space by overwriting the input A, instead of creating a copy. The permute, scale, and sortby keywords are the same as for eigen.
"""
eigvals!(A; permute::Bool=true, scale::Bool=true, sortby)::values

"""
Return the largest eigenvalue of A. The option permute=true permutes the matrix to become closer to upper triangular, and scale=true scales the matrix by its diagonal elements to make rows and columns more equal in norm. Note that if the eigenvalues of A are complex, this method will fail, since complex numbers cannot be sorted.
"""
eigmax(A; permute::Bool=true, scale::Bool=true)::Any

"""
Return the smallest eigenvalue of A. The option permute=true permutes the matrix to become closer to upper triangular, and scale=true scales the matrix by its diagonal elements to make rows and columns more equal in norm. Note that if the eigenvalues of A are complex, this method will fail, since complex numbers cannot be sorted.
"""
eigmin(A; permute::Bool=true, scale::Bool=true)::Any

"""
Return a matrix M whose columns are the eigenvectors of A. (The kth eigenvector can be obtained from the slice M[:, k].)
"""
eigvecs(A::Union{Symmetric, Hermitian, SymTridiagonal}[, eigvals])::Matrix

"""
Compute the eigenvalue decomposition of A, returning an Eigen factorization object F which contains the eigenvalues in F.values and the normalized eigenvectors in the columns of the matrix F.vectors. This corresponds to solving an eigenvalue problem of the form Ax = λx, where A is a matrix, x is an eigenvector, and λ is an eigenvalue. (The kth eigenvector can be obtained from the slice F.vectors[:, k].)
"""
eigen(A; permute::Bool=true, scale::Bool=true, sortby)::Eigen

"""
Same as eigen, but saves space by overwriting the input A (and B), instead of creating a copy.
"""
eigen!(A; permute, scale, sortby)::Any

"""
Same as eigen, but saves space by overwriting the input A (and B), instead of creating a copy.
"""
eigen!(A, B; sortby)::Any

"""
Compute the Hessenberg decomposition of A and return a Hessenberg object. If F is the factorization object, the unitary matrix can be accessed with F.Q (of type LinearAlgebra.HessenbergQ) and the Hessenberg matrix with F.H (of type UpperHessenberg), either of which may be converted to a regular matrix with Matrix(F.H) or Matrix(F.Q).
"""
hessenberg(A)::Hessenberg

"""
hessenberg! is the same as hessenberg, but saves space by overwriting the input A, instead of creating a copy.
"""
hessenberg!(A)::Hessenberg

"""
Computes the Schur factorization of the matrix A. The (quasi) triangular Schur factor can be obtained from the Schur object F with either F.Schur or F.T and the orthogonal/unitary Schur vectors can be obtained with F.vectors or F.Z such that A = F.vectors * F.Schur * F.vectors'. The eigenvalues of A can be obtained with F.values.
"""
schur(A)::F::Schur

"""
Same as schur but uses the input argument A as workspace.
"""
schur!(A)::F::Schur

"""
Reorders the Schur factorization F of a matrix A = Z*T*Z' according to the logical array select returning the reordered factorization F object. The selected eigenvalues appear in the leading diagonal of F.Schur and the corresponding leading columns of F.vectors form an orthogonal/unitary basis of the corresponding right invariant subspace. In the real case, a complex conjugate pair of eigenvalues must be either both included or both excluded via select.
"""
ordschur(F::Schur, select::Union{Vector{Bool},BitVector})::F::Schur

"""
Same as ordschur but overwrites the factorization F.
"""
ordschur!(F::Schur, select::Union{Vector{Bool},BitVector})::F::Schur

"""
Compute the singular value decomposition (SVD) of A and return an SVD object.
"""
svd(A; full::Bool = false, alg::Algorithm = default_svd_alg(A), atol::Real=0, rtol::Real=0)::SVD

"""
svd! is the same as svd, but saves space by overwriting the input A, instead of creating a copy. See documentation of svd for details.
"""
svd!(A; full::Bool = false, alg::Algorithm = default_svd_alg(A), atol::Real=0, rtol::Real=0)::SVD

"""
Return the singular values of A in descending order.
"""
svdvals(A)::Any

"""
Return the singular values of A, saving space by overwriting the input. See also svdvals and svd.
"""
svdvals!(A)::Any

"""
A Givens rotation linear operator. The fields c and s represent the cosine and sine of the rotation angle, respectively. The Givens type supports left multiplication G*A and conjugated transpose right multiplication A*G'. The type doesn't have a size and can therefore be multiplied with matrices of arbitrary size as long as i2<=size(A,2) for G*A or i2<=size(A,1) for A*G'.
"""
Givens(i1,i2,c,s)::G

"""
Computes the Givens rotation G and scalar r such that for any vector x where
"""
givens(f::T, g::T, i1::Integer, i2::Integer)::(G::Givens, r::T)

"""
Return the upper triangle of M starting from the kth superdiagonal.
"""
triu(M, k::Integer = 0)::Any

"""
Upper triangle of a matrix, overwriting M in the process. See also triu.
"""
triu!(M)::Any

"""
Return the lower triangle of M starting from the kth superdiagonal.
"""
tril(M, k::Integer = 0)::Any

"""
Lower triangle of a matrix, overwriting M in the process. See also tril.
"""
tril!(M)::Any

"""
An AbstractRange giving the indices of the kth diagonal of a matrix, specified either by the matrix M itself or by its dimensions m and n. Optionally, an index style may be specified which determines the type of the range returned. If indstyle isa IndexLinear (default), this returns an AbstractRange{Integer}. On the other hand, if indstyle isa IndexCartesian, this returns an AbstractRange{CartesianIndex{2}}.
"""
diagind(M::AbstractMatrix, k::Integer = 0, indstyle::IndexStyle = IndexLinear())::Any

"""
An AbstractRange giving the indices of the kth diagonal of a matrix, specified either by the matrix M itself or by its dimensions m and n. Optionally, an index style may be specified which determines the type of the range returned. If indstyle isa IndexLinear (default), this returns an AbstractRange{Integer}. On the other hand, if indstyle isa IndexCartesian, this returns an AbstractRange{CartesianIndex{2}}.
"""
diagind(M::AbstractMatrix, indstyle::IndexStyle = IndexLinear())::Any

"""
An AbstractRange giving the indices of the kth diagonal of a matrix, specified either by the matrix M itself or by its dimensions m and n. Optionally, an index style may be specified which determines the type of the range returned. If indstyle isa IndexLinear (default), this returns an AbstractRange{Integer}. On the other hand, if indstyle isa IndexCartesian, this returns an AbstractRange{CartesianIndex{2}}.
"""
diagind(::IndexStyle, m::Integer, n::Integer, k::Integer = 0)::Any

"""
An AbstractRange giving the indices of the kth diagonal of a matrix, specified either by the matrix M itself or by its dimensions m and n. Optionally, an index style may be specified which determines the type of the range returned. If indstyle isa IndexLinear (default), this returns an AbstractRange{Integer}. On the other hand, if indstyle isa IndexCartesian, this returns an AbstractRange{CartesianIndex{2}}.
"""
diagind(m::Integer, n::Integer, k::Integer = 0)::Any

"""
The kth diagonal of a matrix, as a vector.
"""
diag(M, k::Integer=0)::Any

"""
Construct a matrix from Pairs of diagonals and vectors. Vector kv.second will be placed on the kv.first diagonal. By default the matrix is square and its size is inferred from kv, but a non-square size m×n (padded with zeros as needed) can be specified by passing m,n as the first arguments. For repeated diagonal indices kv.first the values in the corresponding vectors kv.second will be added.
"""
diagm(kv::Pair{<:Integer,<:AbstractVector}...)::Any

"""
Construct a matrix from Pairs of diagonals and vectors. Vector kv.second will be placed on the kv.first diagonal. By default the matrix is square and its size is inferred from kv, but a non-square size m×n (padded with zeros as needed) can be specified by passing m,n as the first arguments. For repeated diagonal indices kv.first the values in the corresponding vectors kv.second will be added.
"""
diagm(m::Integer, n::Integer, kv::Pair{<:Integer,<:AbstractVector}...)::Any

"""
Return the rank of the QR factorization
"""
rank(::QRSparse{Tv,Ti})::Ti

"""
For any iterable container A (including arrays of any dimension) of numbers (or any element type for which norm is defined), compute the p-norm (defaulting to p=2) as if A were a vector of the corresponding length.
"""
norm(A, p::Real=2)::Any

"""
Compute the operator norm (or matrix norm) induced by the vector p-norm, where valid values of p are 1, 2, or Inf. (Note that for sparse matrices, p=2 is currently not implemented.) Use norm to compute the Frobenius norm.
"""
opnorm(A::AbstractMatrix, p::Real=2)::Any

"""
Normalize the array a in-place so that its p-norm equals unity, i.e. norm(a, p) == 1. See also normalize and norm.
"""
normalize!(a::AbstractArray, p::Real=2)::Any

"""
Normalize a so that its p-norm equals unity, i.e. norm(a, p) == 1. For scalars, this is similar to sign(a), except normalize(0) = NaN. See also normalize!, norm, and sign.
"""
normalize(a, p::Real=2)::Any

"""
Condition number of the matrix M, computed using the operator p-norm. Valid values for p are 1, 2 (default), or Inf.
"""
cond(M, p::Real=2)::Any

"""
\[\kappa_S(M, p) = \left\Vert \left\vert M \right\vert \left\vert M^{-1} \right\vert \right\Vert_p \\ \kappa_S(M, x, p) = \frac{\left\Vert \left\vert M \right\vert \left\vert M^{-1} \right\vert \left\vert x \right\vert \right\Vert_p}{\left \Vert x \right \Vert_p}\]
"""
condskeel(M, [x, p::Real=Inf])::Any

"""
Matrix trace. Sums the diagonal elements of M.
"""
tr(M)::Any

"""
Matrix determinant.
"""
det(M)::Any

"""
Logarithm of matrix determinant. Equivalent to log(det(M)), but may provide increased accuracy and avoids overflow/underflow.
"""
logdet(M)::Any

"""
Log of absolute value of matrix determinant. Equivalent to (log(abs(det(M))), sign(det(M))), but may provide increased accuracy and/or speed.
"""
logabsdet(M)::Any

"""
Computes the Moore-Penrose pseudoinverse.
"""
pinv(M; atol::Real=0, rtol::Real=atol>0 ? 0 : n*ϵ)::Any

"""
Computes the Moore-Penrose pseudoinverse.
"""
pinv(M, rtol::Real)::Any

"""
Computes a basis for the nullspace of M by including the singular vectors of M whose singular values have magnitudes smaller than max(atol, rtol*σ₁), where σ₁ is M's largest singular value.
"""
nullspace(M; atol::Real=0, rtol::Real=atol>0 ? 0 : n*ϵ)::Any

"""
Computes a basis for the nullspace of M by including the singular vectors of M whose singular values have magnitudes smaller than max(atol, rtol*σ₁), where σ₁ is M's largest singular value.
"""
nullspace(M, rtol::Real)::Any

"""
Computes the solution X to the continuous Lyapunov equation AX + XA' + C = 0, where no eigenvalue of A has a zero real part and no two eigenvalues are negative complex conjugates of each other.
"""
lyap(A, C)::Any

"""
Computes the solution X to the Sylvester equation AX + XB + C = 0, where A, B and C have compatible dimensions and A and -B have no eigenvalues with equal real part.
"""
sylvester(A, B, C)::Any

"""
Test that a factorization of a matrix succeeded.
"""
issuccess(F::Factorization)::Any

"""
Test whether a matrix or number is symmetric.
"""
issymmetric(A)::Bool

"""
Test whether a matrix is positive definite (and Hermitian) by trying to perform a Cholesky factorization of A.
"""
isposdef(A)::Bool

"""
Test whether a matrix is positive definite (and Hermitian) by trying to perform a Cholesky factorization of A, overwriting A in the process. See also isposdef.
"""
isposdef!(A)::Bool

"""
Test whether A is lower triangular starting from the kth superdiagonal.
"""
istril(A::AbstractMatrix, k::Integer = 0)::Bool

"""
Test whether A is upper triangular starting from the kth superdiagonal.
"""
istriu(A::AbstractMatrix, k::Integer = 0)::Bool

"""
Test whether a matrix is diagonal in the sense that iszero(A[i,j]) is true unless i == j. Note that it is not necessary for A to be square; if you would also like to check that, you need to check that size(A, 1) == size(A, 2).
"""
isdiag(A)::Bool

"""
Test whether a matrix is Hermitian.
"""
ishermitian(A)::Bool

"""
Transpose array src and store the result in the preallocated array dest, which should have a size corresponding to (size(src,2),size(src,1)). No in-place transposition is supported and unexpected results will happen if src and dest have overlapping memory regions.
"""
transpose!(dest,src)::Any

"""
Conjugate transpose array src and store the result in the preallocated array dest, which should have a size corresponding to (size(src,2),size(src,1)). No in-place transposition is supported and unexpected results will happen if src and dest have overlapping memory regions.
"""
adjoint!(dest,src)::Any

"""
Return the distance between successive array elements in dimension 1 in units of element size.
"""
stride1(A)::Int

"""
Check that a matrix is square, then return its common dimension. For multiple arguments, return a vector.
"""
checksquare(A)::Any

"""
peakflops computes the peak flop rate of the computer by using double precision gemm!. By default, if no arguments are specified, it multiplies two Float64 matrices of size n x n, where n = 4096. If the underlying BLAS is using multiple threads, higher flop rates are realized. The number of BLAS threads can be set with BLAS.set_num_threads(n).
"""
peakflops(n::Integer=4096; eltype::DataType=Float64, ntrials::Integer=3, parallel::Bool=false)::Any

"""
Return the Hermitian part of the square matrix A, defined as (A + A') / 2, as a Hermitian matrix. For real matrices A, this is also known as the symmetric part of A; it is also sometimes called the "operator real part". The optional argument uplo controls the corresponding argument of the Hermitian view. For real matrices, the latter is equivalent to a Symmetric view.
"""
hermitianpart(A::AbstractMatrix, uplo::Symbol=:U)::Hermitian

"""
Overwrite the square matrix A in-place with its Hermitian part (A + A') / 2, and return Hermitian(A, uplo). For real matrices A, this is also known as the symmetric part of A.
"""
hermitianpart!(A::AbstractMatrix, uplo::Symbol=:U)::Hermitian

"""
Efficiently copy elements of matrix A to B with adjunction as follows:
"""
copy_adjoint!(B::AbstractVecOrMat, ir_dest::AbstractRange{Int}, jr_dest::AbstractRange{Int}, A::AbstractVecOrMat, ir_src::AbstractRange{Int}, jr_src::AbstractRange{Int})::B

"""
Efficiently copy elements of matrix A to B with transposition as follows:
"""
copy_transpose!(B::AbstractVecOrMat, ir_dest::AbstractRange{Int}, jr_dest::AbstractRange{Int}, A::AbstractVecOrMat, ir_src::AbstractRange{Int}, jr_src::AbstractRange{Int})::B

"""
Return a Symbol corresponding to the stored triangular half (:U or :L) in the matrix S, that is, the elements are common between S and parent(S) for that triangular half.
"""
uplo(S::Union{Symmetric, Hermitian})::Symbol

"""
Calculates the matrix-matrix or matrix-vector product $A B$ and stores the result in Y, overwriting the existing value of Y. Note that Y must not be aliased with either A or B.
"""
mul!(Y, A, B)::Y

"""
Scale an array B by a scalar a overwriting B in-place. Use rmul! to multiply scalar from right. The scaling operation respects the semantics of the multiplication * between a and an element of B. In particular, this also applies to multiplication involving non-finite numbers such as NaN and ±Inf.
"""
lmul!(a::Number, B::AbstractArray)::Any

"""
Scale an array A by a scalar b overwriting A in-place. Use lmul! to multiply scalar from left. The scaling operation respects the semantics of the multiplication * between an element of A and b. In particular, this also applies to multiplication involving non-finite numbers such as NaN and ±Inf.
"""
rmul!(A::AbstractArray, b::Number)::Any

"""
Compute A \ B in-place and store the result in Y, returning the result.
"""
ldiv!(Y, A, B)::Y

"""
Compute A / B in-place and overwriting A to store the result.
"""
rdiv!(A, B)::Any

"""
Return an appropriate AbstractArray with element type T that may be used to store the result of A * B.
"""
matprod_dest(A, B, T)::Any

"""
Return whether a type T has a unique zero element defined using zero(T). If a type M specializes zero(M), it may also choose to set haszero(M) to true. By default, haszero is assumed to be false, in which case the zero elements are deduced from values rather than the type.
"""
haszero(T::Type)::Any
