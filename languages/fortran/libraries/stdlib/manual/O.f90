!> Bitwise logical OR. This intrinsic routine is provided for backwards compatibility with GNU Fortran 77. For integer arguments, programmers should consider the use of the IOR — Bitwise logical or intrinsic defined by the Fortran standard.
!> The return type is either a scalar INTEGER or a scalar LOGICAL. If the kind type parameters differ, then the smaller kind type is implicitly converted to larger kind, and the return has the larger kind. A boz-literal-constant is converted to an INTEGER with the kind type parameter of the other argument as-if a call to INT — Convert to integer type occurred.
!> GNU extension
intrinsic function OR(I, J)
end function

!> OUT_OF_RANGE(X, MOLD[, ROUND]) determines if the value of X can be safely converted to an object with the type of argument MOLD.
!> The return value is of type LOGICAL. If MOLD is of type INTEGER or UNSIGNED, and ROUND is absent or present with the value false, the result is true if and only if the value of X is an IEEE infinity or NaN, or if the integer with largest magnitude that lies between zero and X inclusive is not representable by objects with the type and kind of MOLD. If MOLD is of type INTEGER or UNSIGNED, and ROUND is present with the value true, the result is true if and only if the value of X is an IEEE infinity or NaN, or if the integer nearest X, or the integer of greater magnitude if two integers are equally near to X, is not representable by objects with the type and kind of MOLD. Otherwise, the result is true if and only if the value of X is an IEEE infinity or NaN that is not supported by objects of the type and kind of MOLD, or if X is a finite number and the result of rounding the value of X to the model for the kind of MOLD has magnitude larger than that of the largest finite number with the same sign as X that is representable by objects with the type and kind of MOLD.
!> Fortran 2018
intrinsic function OUT_OF_RANGE(X, MOLD[, ROUND])
end function
