!> ABORT causes immediate termination of the program. On operating systems that support a core dump, ABORT produces a core dump. It also prints a backtrace, unless -fno-backtrace is given.
!> Does not return.
!> GNU extension
subroutine ABORT()
end subroutine

!> ABS(A) computes the absolute value of A.
!> The return value is of the same type and kind as the argument except the return value is REAL for a COMPLEX argument.
!> Fortran 77 and later, has overloads that are GNU extensions
intrinsic function ABS(A)
end function

!> ACCESS(NAME, MODE) checks whether the file NAME exists, is readable, writable or executable. Except for the executable check, ACCESS can be replaced by Fortran 95’s INQUIRE.
!> Returns a scalar INTEGER, which is 0 if the file is accessible in the given mode; otherwise or if an invalid argument has been given for MODE the value 1 is returned.
!> GNU extension
intrinsic function ACCESS(NAME, MODE)
end function

!> ACHAR(I) returns the character located at position I in the ASCII collating sequence.
!> The return value is of type CHARACTER with a length of one. If the KIND argument is present, the return value is of the specified kind and of the default kind otherwise.
!> Fortran 77 and later, with KIND argument Fortran 2003 and later
intrinsic function ACHAR(I [, KIND])
end function

!> ACOS(X) computes the arccosine of X (inverse of COS(X)).
!> The return value is of the same type and kind as X. The real part of the result is in radians and lies in the range 0 \leq \Re \acos(x) \leq \pi.
!> Fortran 77 and later, for a complex argument Fortran 2008 or later
intrinsic function ACOS(X)
end function

!> ACOSD(X) computes the arccosine of X in degrees (inverse of COSD(X)).
!> The return value is of the same type and kind as X. The real part of the result is in degrees and lies in the range 0 \leq \Re \acos(x) \leq 180.
!> Fortran 2023
intrinsic function ACOSD(X)
end function

!> ACOSH(X) computes the inverse hyperbolic cosine of X.
!> The return value has the same type and kind as X. If X is complex, the imaginary part of the result is in radians and lies between 0 \leq \Im \acosh(x) \leq \pi.
!> Fortran 2008 and later
intrinsic function ACOSH(X)
end function

!> ACOSPI(X) computes \acos(x) / \pi, which is a measure of an angle in half-revolutions.
!> The return value has the same type and kind as X. It is expressed in half-revolutions and satisfies 0 \leq \acospi (x) \leq 1.
!> Fortran 2023
intrinsic function ACOSPI(X)
end function

!> ADJUSTL(STRING) left adjusts a string by removing leading spaces. Spaces are inserted at the end of the string as needed.
!> The return value is of type CHARACTER and of the same kind as STRING where leading spaces are removed and the same number of spaces are inserted on the end of STRING.
!> Fortran 90 and later
intrinsic function ADJUSTL(STRING)
end function

!> ADJUSTR(STRING) right adjusts a string by removing trailing spaces. Spaces are inserted at the start of the string as needed.
!> The return value is of type CHARACTER and of the same kind as STRING where trailing spaces are removed and the same number of spaces are inserted at the start of STRING.
!> Fortran 90 and later
intrinsic function ADJUSTR(STRING)
end function

!> AIMAG(Z) yields the imaginary part of complex argument Z. The IMAG(Z) and IMAGPART(Z) intrinsic functions are provided for compatibility with g77, and their use in new code is strongly discouraged.
!> The return value is of type REAL with the kind type parameter of the argument.
!> Fortran 77 and later, has overloads that are GNU extensions
intrinsic function AIMAG(Z)
end function

!> AINT(A [, KIND]) truncates its argument to a whole number.
!> The return value is of type REAL with the kind type parameter of the argument if the optional KIND is absent; otherwise, the kind type parameter is given by KIND. If the magnitude of X is less than one, AINT(X) returns zero. If the magnitude is equal to or greater than one then it returns the largest whole number that does not exceed its magnitude. The sign is the same as the sign of X.
!> Fortran 77 and later
intrinsic function AINT(A [, KIND])
end function

!> ALARM(SECONDS, HANDLER [, STATUS]) causes external subroutine HANDLER to be executed after a delay of SECONDS by using alarm(2) to set up a signal and signal(2) to catch it. If STATUS is supplied, it is returned with the number of seconds remaining until any previously scheduled alarm was due to be delivered, or zero if there was no previously scheduled alarm.
!> GNU extension
subroutine ALARM(SECONDS, HANDLER [, STATUS])
end subroutine

!> ALL(MASK [, DIM]) determines if all the values are true in MASK in the array along dimension DIM.
!> ALL(MASK) returns a scalar value of type LOGICAL where the kind type parameter is the same as the kind type parameter of MASK. If DIM is present, then ALL(MASK, DIM) returns an array with the rank of MASK minus 1. The shape is determined from the shape of MASK where the DIM dimension is elided. (A) ALL(MASK) is true if all elements of MASK are true. It also is true if MASK has zero size; otherwise, it is false.
!> Fortran 90 and later
intrinsic function ALL(MASK [, DIM])
end function

!> ALLOCATED(ARRAY) and ALLOCATED(SCALAR) check the allocation status of ARRAY and SCALAR, respectively.
!> The return value is a scalar LOGICAL with the default logical kind type parameter. If the argument is allocated, then the result is .TRUE.; otherwise, it returns .FALSE.
!> Fortran 90 and later; for the SCALAR= keyword and allocatable scalar entities, Fortran 2003 and later.
intrinsic function ALLOCATED(ARRAY)
end function

!> Bitwise logical AND. This intrinsic routine is provided for backwards compatibility with GNU Fortran 77. For integer arguments, programmers should consider the use of the IAND — Bitwise logical and intrinsic defined by the Fortran standard.
!> The return type is either a scalar INTEGER or a scalar LOGICAL. If the kind type parameters differ, then the smaller kind type is implicitly converted to larger kind, and the return has the larger kind. A boz-literal-constant is converted to an INTEGER with the kind type parameter of the other argument as-if a call to INT — Convert to integer type occurred.
!> GNU extension
intrinsic function AND(I, J)
end function

!> ANINT(A [, KIND]) rounds its argument to the nearest whole number.
!> The return value is of type real with the kind type parameter of the argument if the optional KIND is absent; otherwise, the kind type parameter is given by KIND. If A is greater than zero, ANINT(A) returns AINT(X+0.5). If A is less than or equal to zero then it returns AINT(X-0.5).
!> Fortran 77 and later
intrinsic function ANINT(A [, KIND])
end function

!> ANY(MASK [, DIM]) determines if any of the values in the logical array MASK along dimension DIM are .TRUE..
!> ANY(MASK) returns a scalar value of type LOGICAL where the kind type parameter is the same as the kind type parameter of MASK. If DIM is present, then ANY(MASK, DIM) returns an array with the rank of MASK minus 1. The shape is determined from the shape of MASK where the DIM dimension is elided. (A) ANY(MASK) is true if any element of MASK is true; otherwise, it is false. It also is false if MASK has zero size.
!> Fortran 90 and later
intrinsic function ANY(MASK [, DIM])
end function

!> ASIN(X) computes the arcsine of its X (inverse of SIN(X)).
!> The return value is of the same type and kind as X. The real part of the result is in radians and lies in the range -\pi/2 \leq \Re \asin(x) \leq \pi/2.
!> Fortran 77 and later, for a complex argument Fortran 2008 or later
intrinsic function ASIN(X)
end function

!> ASIND(X) computes the arcsine of its X in degrees (inverse of SIND(X)).
!> The return value is of the same type and kind as X. The result is in degrees and lies in the range -90 \leq \Re \asin(x) \leq 90.
!> Fortran 2023
intrinsic function ASIND(X)
end function

!> ASINH(X) computes the inverse hyperbolic sine of X.
!> The return value is of the same type and kind as X. If X is complex, the imaginary part of the result is in radians and lies between -\pi/2 \leq \Im \asinh(x) \leq \pi/2.
!> Fortran 2008 and later
intrinsic function ASINH(X)
end function

!> ASINPI(X) computes \asin(x) / \pi, which is a measure of an angle in half-revolutions.
!> The return value has the same type and kind as X. It is expressed in half-revolutions and satisfies -0.5 \leq \asinpi (x) \leq 0.5.
!> Fortran 2023
intrinsic function ASINPI(X)
end function

!> ASSOCIATED(POINTER [, TARGET]) determines the status of the pointer POINTER or if POINTER is associated with the target TARGET.
!> ASSOCIATED(POINTER) returns a scalar value of type LOGICAL(4). There are several cases: (A) When the optional TARGET is not present then ASSOCIATED(POINTER) is true if POINTER is associated with a target; otherwise, it returns false.
!> Fortran 90 and later
intrinsic function ASSOCIATED(POINTER [, TARGET])
end function

!> ATAN(X) computes the arctangent of X.
!> The return value is of the same type and kind as X. If Y is present, the result is identical to ATAN2(Y,X). Otherwise, it is the arctangent of X, where the real part of the result is in radians and lies in the range -\pi/2 \leq \Re \atan(x) \leq \pi/2.
!> Fortran 77 and later, for a complex argument and for two arguments Fortran 2008 or later
intrinsic function ATAN(X)
end function

!> ATAN2(Y, X) computes the principal value of the argument function of the complex number X + i Y. This function can be used to transform from Cartesian into polar coordinates and allows to determine the angle in the correct quadrant.
!> The return value has the same type and kind type parameter as Y. It is the principal value of the complex number X + i Y. If X is nonzero, then it lies in the range -\pi \le \atan (x) \leq \pi. The sign is positive if Y is positive. If Y is zero, then the return value is zero if X is strictly positive, \pi if X is negative and Y is positive zero (or the processor does not handle signed zeros), and -\pi if X is negative and Y is negative zero. Finally, if X is zero, then the magnitude of the result is \pi/2.
!> Fortran 77 and later
intrinsic function ATAN2(Y, X)
end function

!> ATAN2D(Y, X) computes the principal value of the argument function of the complex number X + i Y in degrees. This function can be used to transform from Cartesian into polar coordinates and allows to determine the angle in the correct quadrant.
!> The return value has the same type and kind type parameter as Y. It is the principal value of the complex number X + i Y. If X is nonzero, then it lies in the range -180 \le \atan (x) \leq 180. The sign is positive if Y is positive. If Y is zero, then the return value is zero if X is strictly positive, 180 if X is negative and Y is positive zero (or the processor does not handle signed zeros), and -180 if X is negative and Y is negative zero. Finally, if X is zero, then the magnitude of the result is 90.
!> Fortran 2023
intrinsic function ATAN2D(Y, X)
end function

!> ATAN2PI(Y, X) computes {\rm {atan2}}(y, x) / \pi, and provides a measure of an angle in half-revolutions within the proper quadrant.
!> The return value has the same type and kind type parameter as Y and satisfies -1 \leq {\rm {atan2}}(y, x) / \pi \leq 1.
!> Fortran 2023
intrinsic function ATAN2PI(Y, X)
end function

!> ATAND(X) computes the arctangent of X in degrees (inverse of TAND — Tangent function, degrees).
!> The return value is of the same type and kind as X. If Y is present, the result is identical to ATAN2D(Y, X). Otherwise, the result is in degrees and lies in the range -90 \leq \atand(x) \leq 90.
!> Fortran 2023
intrinsic function ATAND(X)
end function

!> ATANH(X) computes the inverse hyperbolic tangent of X.
!> The return value has same type and kind as X. If X is complex, the imaginary part of the result is in radians and lies between -\pi/2 \leq \Im \atanh(x) \leq \pi/2.
!> Fortran 2008 and later
intrinsic function ATANH(X)
end function

!> ATANPI(X) computes \atan(x) / \pi. ATANPI(Y, X) computes {\rm atan2}(y, x) / \pi. These provide a measure of an angle in half-revolutions.
!> The return value has the same type and kind as X. It is expressed in half-revolutions and satisfies -0.5 \leq \atanpi (x) \leq 0.5.
!> Fortran 2023
intrinsic function ATANPI(X)
end function

!> ATOMIC_ADD(ATOM, VALUE) atomically adds the value of VALUE to the variable ATOM. When STAT is present and the invocation was successful, it is assigned the value 0. If it is present and the invocation has failed, it is assigned a positive value; in particular, for a coindexed ATOM, if the remote image has stopped, it is assigned the value of ISO_FORTRAN_ENV’s STAT_STOPPED_IMAGE and if the remote image has failed, the value STAT_FAILED_IMAGE.
!> TS 18508 or later
subroutine ATOMIC_ADD(ATOM, VALUE [, STAT])
end subroutine

!> ATOMIC_AND(ATOM, VALUE) atomically defines ATOM with the bitwise AND between the values of ATOM and VALUE. When STAT is present and the invocation was successful, it is assigned the value 0. If it is present and the invocation has failed, it is assigned a positive value; in particular, for a coindexed ATOM, if the remote image has stopped, it is assigned the value of ISO_FORTRAN_ENV’s STAT_STOPPED_IMAGE and if the remote image has failed, the value STAT_FAILED_IMAGE.
!> TS 18508 or later
subroutine ATOMIC_AND(ATOM, VALUE [, STAT])
end subroutine

!> ATOMIC_CAS compares the variable ATOM with the value of COMPARE; if the value is the same, ATOM is set to the value of NEW. Additionally, OLD is set to the value of ATOM that was used for the comparison. When STAT is present and the invocation was successful, it is assigned the value 0. If it is present and the invocation has failed, it is assigned a positive value; in particular, for a coindexed ATOM, if the remote image has stopped, it is assigned the value of ISO_FORTRAN_ENV’s STAT_STOPPED_IMAGE and if the remote image has failed, the value STAT_FAILED_IMAGE.
!> TS 18508 or later
subroutine ATOMIC_CAS(ATOM, OLD, COMPARE, NEW [, STAT])
end subroutine

!> ATOMIC_DEFINE(ATOM, VALUE) defines the variable ATOM with the value VALUE atomically. When STAT is present and the invocation was successful, it is assigned the value 0. If it is present and the invocation has failed, it is assigned a positive value; in particular, for a coindexed ATOM, if the remote image has stopped, it is assigned the value of ISO_FORTRAN_ENV’s STAT_STOPPED_IMAGE and if the remote image has failed, the value STAT_FAILED_IMAGE.
!> Fortran 2008 and later; with STAT, TS 18508 or later
subroutine ATOMIC_DEFINE(ATOM, VALUE [, STAT])
end subroutine

!> ATOMIC_FETCH_ADD(ATOM, VALUE, OLD) atomically stores the value of ATOM in OLD and adds the value of VALUE to the variable ATOM. When STAT is present and the invocation was successful, it is assigned the value 0. If it is present and the invocation has failed, it is assigned a positive value; in particular, for a coindexed ATOM, if the remote image has stopped, it is assigned the value of ISO_FORTRAN_ENV’s STAT_STOPPED_IMAGE and if the remote image has failed, the value STAT_FAILED_IMAGE.
!> TS 18508 or later
subroutine ATOMIC_FETCH_ADD(ATOM, VALUE, OLD [, STAT])
end subroutine

!> ATOMIC_AND(ATOM, VALUE) atomically stores the value of ATOM in OLD and defines ATOM with the bitwise AND between the values of ATOM and VALUE. When STAT is present and the invocation was successful, it is assigned the value 0. If it is present and the invocation has failed, it is assigned a positive value; in particular, for a coindexed ATOM, if the remote image has stopped, it is assigned the value of ISO_FORTRAN_ENV’s STAT_STOPPED_IMAGE and if the remote image has failed, the value STAT_FAILED_IMAGE.
!> TS 18508 or later
subroutine ATOMIC_FETCH_AND(ATOM, VALUE, OLD [, STAT])
end subroutine

!> ATOMIC_OR(ATOM, VALUE) atomically stores the value of ATOM in OLD and defines ATOM with the bitwise OR between the values of ATOM and VALUE. When STAT is present and the invocation was successful, it is assigned the value 0. If it is present and the invocation has failed, it is assigned a positive value; in particular, for a coindexed ATOM, if the remote image has stopped, it is assigned the value of ISO_FORTRAN_ENV’s STAT_STOPPED_IMAGE and if the remote image has failed, the value STAT_FAILED_IMAGE.
!> TS 18508 or later
subroutine ATOMIC_FETCH_OR(ATOM, VALUE, OLD [, STAT])
end subroutine

!> ATOMIC_XOR(ATOM, VALUE) atomically stores the value of ATOM in OLD and defines ATOM with the bitwise XOR between the values of ATOM and VALUE. When STAT is present and the invocation was successful, it is assigned the value 0. If it is present and the invocation has failed, it is assigned a positive value; in particular, for a coindexed ATOM, if the remote image has stopped, it is assigned the value of ISO_FORTRAN_ENV’s STAT_STOPPED_IMAGE and if the remote image has failed, the value STAT_FAILED_IMAGE.
!> TS 18508 or later
subroutine ATOMIC_FETCH_XOR(ATOM, VALUE, OLD [, STAT])
end subroutine

!> ATOMIC_OR(ATOM, VALUE) atomically defines ATOM with the bitwise AND between the values of ATOM and VALUE. When STAT is present and the invocation was successful, it is assigned the value 0. If it is present and the invocation has failed, it is assigned a positive value; in particular, for a coindexed ATOM, if the remote image has stopped, it is assigned the value of ISO_FORTRAN_ENV’s STAT_STOPPED_IMAGE and if the remote image has failed, the value STAT_FAILED_IMAGE.
!> TS 18508 or later
subroutine ATOMIC_OR(ATOM, VALUE [, STAT])
end subroutine

!> ATOMIC_DEFINE(ATOM, VALUE) atomically assigns the value of the variable ATOM to VALUE. When STAT is present and the invocation was successful, it is assigned the value 0. If it is present and the invocation has failed, it is assigned a positive value; in particular, for a coindexed ATOM, if the remote image has stopped, it is assigned the value of ISO_FORTRAN_ENV’s STAT_STOPPED_IMAGE and if the remote image has failed, the value STAT_FAILED_IMAGE.
!> Fortran 2008 and later; with STAT, TS 18508 or later
subroutine ATOMIC_REF(VALUE, ATOM [, STAT])
end subroutine

!> ATOMIC_AND(ATOM, VALUE) atomically defines ATOM with the bitwise XOR between the values of ATOM and VALUE. When STAT is present and the invocation was successful, it is assigned the value 0. If it is present and the invocation has failed, it is assigned a positive value; in particular, for a coindexed ATOM, if the remote image has stopped, it is assigned the value of ISO_FORTRAN_ENV’s STAT_STOPPED_IMAGE and if the remote image has failed, the value STAT_FAILED_IMAGE.
!> TS 18508 or later
subroutine ATOMIC_XOR(ATOM, VALUE [, STAT])
end subroutine
