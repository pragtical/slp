!> Compute the absolute value of a number.
numeric function ABS(A)
end function

!> Select the largest of the supplied values.
numeric function MAX(A1, A2, ...)
end function

!> Select the smallest of the supplied values.
numeric function MIN(A1, A2, ...)
end function

!> Count array elements. Supply `DIM` to query the extent along one axis.
integer function SIZE(ARRAY, DIM, KIND)
end function

!> Return a vector containing the extent along each dimension.
integer array function SHAPE(SOURCE, KIND)
end function

!> Report the declared character length including trailing blanks. Use `LEN_TRIM` to omit them.
integer function LEN(STRING, KIND)
end function

!> Remove leading and trailing whitespace.
character function TRIM(STRING)
end function

!> Reduce the selected array elements along `DIM` or across the complete array if omitted.
numeric function SUM(ARRAY, DIM, MASK)
end function

!> Reduce the selected array elements along `DIM` or across the complete array if omitted.
numeric function PRODUCT(ARRAY, DIM, MASK)
end function

!> Multiply conformable matrices or a matrix and vector. Use `*` for elementwise multiplication.
array function MATMUL(MATRIX_A, MATRIX_B)
end function

!> Combine two equal-sized vectors into a scalar inner product.
scalar function DOT_PRODUCT(VECTOR_A, VECTOR_B)
end function

!> Compute a square root.
numeric function SQRT(X)
end function

!> Compute the sine of an angle in radians.
numeric function SIN(X)
end function

!> Compute the cosine of an angle in radians.
numeric function COS(X)
end function

!> Check whether an allocatable variable has storage before using it.
logical function ALLOCATED(ARRAY)
end function

!> Test whether an optional argument was supplied to the current procedure.
logical function PRESENT(A)
end function

!> Fill a real scalar or array with pseudorandom values in [0, 1).
!> Use call random_number(samples) to fill an entire array at once.
subroutine RANDOM_NUMBER(HARVEST)
end subroutine
