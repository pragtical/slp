!> Stores the elements of ARRAY in an array of rank one. The beginning of the resulting array is made up of elements whose MASK equals TRUE. Afterwards, positions are filled with elements taken from VECTOR.
!> The result is an array of rank one and the same type as that of ARRAY. If VECTOR is present, the result size is that of VECTOR, the number of TRUE values in MASK otherwise.
!> Fortran 90 and later
intrinsic function PACK(ARRAY, MASK[,VECTOR])
end function

!> Calculates the parity, i.e. the reduction using .XOR., of MASK along dimension DIM.
!> The result is of the same type as MASK. If DIM is absent, a scalar with the parity of all elements in MASK is returned, i.e. true if an odd number of elements is .true. and false otherwise. If DIM is present, an array of rank n-1, where n equals the rank of ARRAY, and a shape similar to that of MASK with dimension DIM dropped is returned.
!> Fortran 2008 and later
intrinsic function PARITY(MASK[, DIM])
end function

!> Prints (on the C stderr stream) a newline-terminated error message corresponding to the last system error. This is prefixed by STRING, a colon and a space. See perror(3).
!> GNU extension
subroutine PERROR(STRING)
end subroutine

!> POPCNT(I) returns the number of bits set (’1’ bits) in the binary representation of I.
!> The return value is of type INTEGER and of the default integer kind.
!> Fortran 2008 and later
intrinsic function POPCNT(I)
end function

!> POPPAR(I) returns parity of the integer I, i.e. the parity of the number of bits set (’1’ bits) in the binary representation of I. It is equal to 0 if I has an even number of bits set, and 1 for an odd number of ’1’ bits.
!> The return value is of type INTEGER and of the default integer kind.
!> Fortran 2008 and later
intrinsic function POPPAR(I)
end function

!> PRECISION(X) returns the decimal precision in the model of the type of X.
!> The return value is of type INTEGER and of the default integer kind.
!> Fortran 90 and later
intrinsic function PRECISION(X)
end function

!> Determines whether an optional dummy argument is present.
!> Returns either TRUE if the optional argument A is present, or FALSE otherwise.
!> Fortran 90 and later
intrinsic function PRESENT(A)
end function

!> Multiplies the elements of ARRAY along dimension DIM if the corresponding element in MASK is TRUE.
!> The result is of the same type as ARRAY. If DIM is absent, a scalar with the product of all elements in ARRAY is returned. Otherwise, an array of rank n-1, where n equals the rank of ARRAY, and a shape similar to that of ARRAY with dimension DIM dropped is returned.
!> Fortran 90 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function PRODUCT(ARRAY[, MASK])
end function
