!> RADIX(X) returns the base of the model representing the entity X.
!> The return value is a scalar of type INTEGER and of the default integer kind.
!> Fortran 90 and later
intrinsic function RADIX(X)
end function

!> For compatibility with HP FORTRAN 77/iX, the RAN intrinsic is provided as an alias for RAND. See RAND — Real pseudo-random number for complete documentation.
!> GNU extension
intrinsic function RAN()
end function

!> RAND(FLAG) returns a pseudo-random number from a uniform distribution between 0 and 1. If FLAG is 0, the next number in the current sequence is returned; if FLAG is 1, the generator is restarted by CALL SRAND(0); if FLAG has any other value, it is used as a new seed with SRAND. This intrinsic routine is provided for backwards compatibility with GNU Fortran 77. It implements a simple modulo generator as provided by g77. For new code, one should consider the use of RANDOM_NUMBER — Pseudo-random number as it implements a superior algorithm.
!> The return value is of REAL type and the default kind.
!> GNU extension
intrinsic function RAND(I)
end function

!> Initializes the state of the pseudorandom number generator used by RANDOM_NUMBER.
!> Fortran 2018
subroutine RANDOM_INIT(REPEATABLE, IMAGE_DISTINCT)
end subroutine

!> For REAL argument, returns a single pseudorandom number or an array of pseudorandom numbers from the uniform distribution over the range 0 <= x < 1. For UNSIGNED argument returns a single pseudorandom number or an array of pseudorandom numbers in over the range of 0 <= x <= HUGE(HARVEST). The runtime-library implements the xoshiro256** pseudorandom number generator (PRNG). This generator has a period of 2^{256} - 1, and when using multiple threads up to 2^{128} threads can each generate 2^{128} random numbers before any aliasing occurs. Note that in a multi-threaded program (e.g. using OpenMP directives), each thread has its own random number state. For details of the seeding procedure, see the documentation for the RANDOM_SEED intrinsic.
!> Fortran 90 and later, extension for UNSIGNED (see Unsigned integers)
subroutine RANDOM_NUMBER(HARVEST)
end subroutine

!> Restarts or queries the state of the pseudorandom number generator used by RANDOM_NUMBER. If RANDOM_SEED is called without arguments, it is seeded with random data retrieved from the operating system. As an extension to the Fortran standard, the GFortran RANDOM_NUMBER supports multiple threads. Each thread in a multi-threaded program has its own seed. When RANDOM_SEED is called either without arguments or with the PUT argument, the given seed is copied into a master seed as well as the seed of the current thread. When a new thread uses RANDOM_NUMBER for the first time, the seed is copied from the master seed, and forwarded N * 2^{128} steps to guarantee that the random stream does not alias any other stream in the system, where N is the number of threads that have used RANDOM_NUMBER so far during the program execution.
!> Fortran 90 and later
subroutine RANDOM_SEED([SIZE, PUT, GET])
end subroutine

!> RANGE(X) returns the decimal exponent range in the model of the type of X.
!> The return value is of type INTEGER and of the default integer kind.
!> Fortran 90 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function RANGE(X)
end function

!> RANK(A) returns the rank of a scalar or array data object.
!> The return value is of type INTEGER and of the default integer kind. For arrays, their rank is returned; for scalars zero is returned.
!> Technical Specification (TS) 29113
intrinsic function RANK(A)
end function

!> REAL(A [, KIND]) converts its argument A to a real type. The REALPART function is provided for compatibility with g77, and its use is strongly discouraged.
!> These functions return a REAL variable or array under the following rules: (A) REAL(A) is converted to a default real type if A is an integer, real or unsigned variable.
!> Fortran 77 and later, with KIND argument Fortran 90 and later, has GNU extensions. Extension for UNSIGNED (see Unsigned integers).
intrinsic function REAL(A [, KIND])
end function

!> Renames a file from file PATH1 to PATH2. A null character (CHAR(0)) can be used to mark the end of the names in PATH1 and PATH2; otherwise, trailing blanks in the file names are ignored. If the STATUS argument is supplied, it contains 0 on success or a nonzero error code upon return; see rename(2). This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> GNU extension
subroutine RENAME(PATH1, PATH2 [, STATUS])
end subroutine

!> Concatenates NCOPIES copies of a string.
!> A new scalar of type CHARACTER built up from NCOPIES copies of STRING.
!> Fortran 90 and later
intrinsic function REPEAT(STRING, NCOPIES)
end function

!> Reshapes SOURCE to correspond to SHAPE. If necessary, the new array may be padded with elements from PAD or permuted as defined by ORDER.
!> The result is an array of shape SHAPE with the same type as SOURCE.
!> Fortran 90 and later
intrinsic function RESHAPE(SOURCE, SHAPE[, PAD, ORDER])
end function

!> RRSPACING(X) returns the reciprocal of the relative spacing of model numbers near X.
!> The return value is of the same type and kind as X. The value returned is equal to ABS(FRACTION(X)) * FLOAT(RADIX(X))**DIGITS(X).
!> Fortran 90 and later
intrinsic function RRSPACING(X)
end function

!> RSHIFT returns a value corresponding to I with all of the bits shifted right by SHIFT places. SHIFT shall be nonnegative and less than or equal to BIT_SIZE(I), otherwise the result value is undefined. Bits shifted out from the right end are lost. The fill is arithmetic: the bits shifted in from the left end are equal to the leftmost bit, which in two’s complement representation is the sign bit. This function has been superseded by the SHIFTA intrinsic, which is standard in Fortran 2008 and later.
!> The return value is of type INTEGER and of the same kind as I.
!> GNU extension
intrinsic function RSHIFT(I, SHIFT)
end function
