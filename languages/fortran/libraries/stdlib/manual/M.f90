!> MALLOC(SIZE) allocates SIZE bytes of dynamic memory and returns the address of the allocated memory. The MALLOC intrinsic is an extension intended to be used with Cray pointers, and is provided in GNU Fortran to allow the user to compile legacy code. For new code using Fortran 95 pointers, the memory allocation intrinsic is ALLOCATE.
!> The return value is of type INTEGER(K), with K such that variables of type INTEGER(K) have the same size as C pointers (sizeof(void *)).
!> GNU extension
intrinsic function MALLOC(SIZE)
end function

!> MASKL(I[, KIND]) has its leftmost I bits set to 1, and the remaining bits set to 0.
!> The return value is of type INTEGER. If KIND is present, it specifies the kind value of the return type; otherwise, it is of the default integer kind.
!> Fortran 2008 and later
intrinsic function MASKL(I[, KIND])
end function

!> MASKL(I[, KIND]) has its rightmost I bits set to 1, and the remaining bits set to 0.
!> The return value is of type INTEGER. If KIND is present, it specifies the kind value of the return type; otherwise, it is of the default integer kind.
!> Fortran 2008 and later
intrinsic function MASKR(I[, KIND])
end function

!> Performs a matrix multiplication on numeric or logical arguments.
!> The matrix product of MATRIX_A and MATRIX_B. The type and kind of the result follow the usual type and kind promotion rules, as for the * or .AND. operators.
!> Fortran 90 and later. Extension forUNSIGNED (see Unsigned integers)
intrinsic function MATMUL(MATRIX_A, MATRIX_B)
end function

!> Returns the argument with the largest (most positive) value.
!> The return value corresponds to the maximum value among the arguments, and has the same type and kind as the first argument.
!> Fortran 77 and later. Extension for UNSIGNED (see Unsigned integers)
intrinsic function MAX(A1, A2 [, A3 [, ...]])
end function

!> MAXEXPONENT(X) returns the maximum exponent in the model of the type of X.
!> The return value is of type INTEGER and of the default integer kind.
!> Fortran 90 and later
intrinsic function MAXEXPONENT(X)
end function

!> Determines the location of the element in the array with the maximum value, or, if the DIM argument is supplied, determines the locations of the maximum element along each row of the array in the DIM direction. If MASK is present, only the elements for which MASK is .TRUE. are considered. If more than one element in the array has the maximum value, the location returned is that of the first such element in array element order if the BACK is not present, or is false; if BACK is true, the location returned is that of the last such element. If the array has zero size, or all of the elements of MASK are .FALSE., then the result is an array of zeroes. Similarly, if DIM is supplied and all of the elements of MASK along a given row are zero, the result value for that row is zero.
!> If DIM is absent, the result is a rank-one array with a length equal to the rank of ARRAY. If DIM is present, the result is an array with a rank one less than the rank of ARRAY, and a size corresponding to the size of ARRAY with the DIM dimension removed. If DIM is present and ARRAY has a rank of one, the result is a scalar. If the optional argument KIND is present, the result is an integer of kind KIND, otherwise it is of default kind.
!> Fortran 95 and later; ARRAY of CHARACTER and the KIND argument are available in Fortran 2003 and later. The BACK argument is available in Fortran 2008 and later. Extension forUNSIGNED (see Unsigned integers).
intrinsic function MAXLOC(ARRAY, DIM [, MASK] [,KIND] [,BACK])
end function

!> Determines the maximum value of the elements in an array value, or, if the DIM argument is supplied, determines the maximum value along each row of the array in the DIM direction. If MASK is present, only the elements for which MASK is .TRUE. are considered. If the array has zero size, or all of the elements of MASK are .FALSE., then the result is -HUGE(ARRAY) if ARRAY is of type INTEGER or REAL, 0 if it is type UNSIGNED. or a string of nulls if ARRAY is of character type.
!> If DIM is absent, or if ARRAY has a rank of one, the result is a scalar. If DIM is present, the result is an array with a rank one less than the rank of ARRAY, and a size corresponding to the size of ARRAY with the DIM dimension removed. In all cases, the result is of the same type and kind as ARRAY.
!> Fortran 90 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function MAXVAL(ARRAY, DIM [, MASK])
end function

!> Returns the number of clock ticks since the start of the process, based on the function clock(3) in the C standard library. This intrinsic is not fully portable, such as to systems with 32-bit INTEGER types but supporting times wider than 32 bits. Therefore, the values returned by this intrinsic might be, or become, negative, or numerically less than previous values, during a single run of the compiled program.
!> The return value is a scalar of type INTEGER(4), equal to the number of clock ticks since the start of the process, or -1 if the system does not support clock(3).
!> GNU extension
intrinsic function MCLOCK()
end function

!> Returns the number of clock ticks since the start of the process, based on the function clock(3) in the C standard library. Warning: this intrinsic does not increase the range of the timing values over that returned by clock(3). On a system with a 32-bit clock(3), MCLOCK8 returns a 32-bit value, even though it is converted to a 64-bit INTEGER(8) value. That means overflows of the 32-bit value can still occur. Therefore, the values returned by this intrinsic might be or become negative or numerically less than previous values during a single run of the compiled program.
!> The return value is a scalar of type INTEGER(8), equal to the number of clock ticks since the start of the process, or -1 if the system does not support clock(3).
!> GNU extension
intrinsic function MCLOCK8()
end function

!> Select values from two arrays according to a logical mask. The result is equal to TSOURCE if MASK is .TRUE., or equal to FSOURCE if it is .FALSE..
!> The result is of the same type and type parameters as TSOURCE.
!> Fortran 90 and later
intrinsic function MERGE(TSOURCE, FSOURCE, MASK)
end function

!> MERGE_BITS(I, J, MASK) merges the bits of I and J as determined by the mask. The i-th bit of the result is equal to the i-th bit of I if the i-th bit of MASK is 1; it is equal to the i-th bit of J otherwise.
!> The result is of the same type and kind as I.
!> Fortran 2008 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function MERGE_BITS(I, J, MASK)
end function

!> Returns the argument with the smallest (most negative) value.
!> The return value corresponds to the minimum value among the arguments, and has the same type and kind as the first argument.
!> Fortran 77 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function MIN(A1, A2 [, A3, ...])
end function

!> MINEXPONENT(X) returns the minimum exponent in the model of the type of X.
!> The return value is of type INTEGER and of the default integer kind.
!> Fortran 90 and later
intrinsic function MINEXPONENT(X)
end function

!> Determines the location of the element in the array with the minimum value, or, if the DIM argument is supplied, determines the locations of the minimum element along each row of the array in the DIM direction. If MASK is present, only the elements for which MASK is .TRUE. are considered. If more than one element in the array has the minimum value, the location returned is that of the first such element in array element order if the BACK is not present, or is false; if BACK is true, the location returned is that of the last such element. If the array has zero size, or all of the elements of MASK are .FALSE., then the result is an array of zeroes. Similarly, if DIM is supplied and all of the elements of MASK along a given row are zero, the result value for that row is zero.
!> If DIM is absent, the result is a rank-one array with a length equal to the rank of ARRAY. If DIM is present, the result is an array with a rank one less than the rank of ARRAY, and a size corresponding to the size of ARRAY with the DIM dimension removed. If DIM is present and ARRAY has a rank of one, the result is a scalar. If the optional argument KIND is present, the result is an integer of kind KIND, otherwise it is of default kind.
!> Fortran 90 and later; ARRAY of CHARACTER and the KIND argument are available in Fortran 2003 and later. The BACK argument is available in Fortran 2008 and later. Extension for UNSIGNED (see Unsigned integers).
intrinsic function MINLOC(ARRAY, DIM [, MASK] [,KIND] [,BACK])
end function

!> Determines the minimum value of the elements in an array value, or, if the DIM argument is supplied, determines the minimum value along each row of the array in the DIM direction. If MASK is present, only the elements for which MASK is .TRUE. are considered. If the array has zero size, or all of the elements of MASK are .FALSE., then the result is HUGE(ARRAY) if ARRAY is numeric, or a string of CHAR(255) characters if ARRAY is of character type.
!> If DIM is absent, or if ARRAY has a rank of one, the result is a scalar. If DIM is present, the result is an array with a rank one less than the rank of ARRAY, and a size corresponding to the size of ARRAY with the DIM dimension removed. In all cases, the result is of the same type and kind as ARRAY.
!> Fortran 90 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function MINVAL(ARRAY, DIM [, MASK])
end function

!> MOD(A,P) computes the remainder of the division of A by P.
!> The return value is the result of A - (INT(A/P) * P). The type and kind of the return value is the same as that of the arguments. The returned value has the same sign as A and a magnitude less than the magnitude of P. (As a GNU extension, kind is the largest kind of the actual arguments.)
!> Fortran 77 and later, has overloads that are GNU extensions. Extension for UNSIGNED.
intrinsic function MOD(A, P)
end function

!> MODULO(A,P) computes the A modulo P.
!> The type and kind of the result are those of the arguments. (As a GNU extension, kind is the largest kind of the actual arguments.) If A and P are of type INTEGER or UNSIGNED: MODULO(A,P) has the value R such that A=Q*P+R, where Q is an integer and R is between 0 (inclusive) and P (exclusive).
!> Fortran 95 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function MODULO(A, P)
end function

!> MOVE_ALLOC(FROM, TO) moves the allocation from FROM to TO. FROM becomes deallocated in the process.
!> None
!> Fortran 2003 and later
subroutine MOVE_ALLOC(FROM, TO)
end subroutine

!> Moves LEN bits from positions FROMPOS through FROMPOS+LEN-1 of FROM to positions TOPOS through TOPOS+LEN-1 of TO. The portion of argument TO not affected by the movement of bits is unchanged. The values of FROMPOS+LEN-1 and TOPOS+LEN-1 must be less than BIT_SIZE(FROM).
!> Fortran 90 and later, has overloads that are GNU extensions. Extension for UNSIGNED (see Unsigned integers).
subroutine MVBITS(FROM, FROMPOS, LEN, TO, TOPOS)
end subroutine
