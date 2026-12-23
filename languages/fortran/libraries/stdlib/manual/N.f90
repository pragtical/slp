!> NEAREST(X, S) returns the processor-representable number nearest to X in the direction indicated by the sign of S.
!> The return value is of the same type as X. If S is positive, NEAREST returns the processor-representable number greater than X and nearest to it. If S is negative, NEAREST returns the processor-representable number smaller than X and nearest to it.
!> Fortran 90 and later
intrinsic function NEAREST(X, S)
end function

!> NEW_LINE(C) returns the new-line character.
!> Returns a CHARACTER scalar of length one with the new-line character of the same kind as parameter C.
!> Fortran 2003 and later
intrinsic function NEW_LINE(C)
end function

!> NINT(A) rounds its argument to the nearest whole number.
!> Returns A with the fractional portion of its magnitude eliminated by rounding to the nearest whole number and with its sign preserved, converted to an INTEGER of the default kind.
!> Fortran 77 and later, with KIND argument Fortran 90 and later
intrinsic function NINT(A [, KIND])
end function

!> Calculates the Euclidean vector norm (L_2 norm) of ARRAY along dimension DIM.
!> The result is of the same type as ARRAY. If DIM is absent, a scalar with the square root of the sum of all elements in ARRAY squared is returned. Otherwise, an array of rank n-1, where n equals the rank of ARRAY, and a shape similar to that of ARRAY with dimension DIM dropped is returned.
!> Fortran 2008 and later
intrinsic function NORM2(ARRAY[, DIM])
end function

!> NOT returns the bitwise Boolean inverse of I.
!> The return type is INTEGER, of the same kind as the argument.
!> Fortran 90 and later, has overloads that are GNU extensions, extension for UNSIGNED (see Unsigned integers)
intrinsic function NOT(I)
end function

!> Returns a disassociated pointer. If MOLD is present, a disassociated pointer of the same type is returned, otherwise the type is determined by context. In Fortran 95, MOLD is optional. Please note that Fortran 2003 includes cases where it is required.
!> A disassociated pointer.
!> Fortran 95 and later
intrinsic function NULL([MOLD])
end function

!> Returns the number of images in the current team or the given team.
!> Scalar default-kind integer. Can be called without any arguments or a team type argument or a team_number argument.
!> Fortran 2008 and later. With TEAM or TEAM_NUMBER argument, Fortran 2018 and later.
intrinsic function NUM_IMAGES([TEAM])
end function
