!> C_ASSOCIATED(CPTR1[, CPTR2]) determines the status of the C pointer CPTR1 or if CPTR1 is associated with the target CPTR2.
!> The return value is of type LOGICAL; it is .false. if either CPTR1 is a C NULL pointer or if CPTR1 and CPTR2 point to different addresses.
!> Fortran 2003 and later
intrinsic function C_ASSOCIATED(CPTR1[, CPTR2])
end function

!> C_F_POINTER(CPTR, FPTR[, SHAPE, LOWER]) assigns the target of the C pointer CPTR to the Fortran pointer FPTR and specifies its shape. For an array FPTR, the lower bounds are specified by LOWER if present and otherwise equal to 1.
!> Fortran 2003 and later, with LOWER argument Fortran 2023 and later
subroutine C_F_POINTER(CPTR, FPTR[, SHAPE, LOWER])
end subroutine

!> C_F_PROCPOINTER(CPTR, FPTR) Assign the target of the C function pointer CPTR to the Fortran procedure pointer FPTR.
!> Fortran 2003 and later
subroutine C_F_PROCPOINTER(CPTR, FPTR)
end subroutine

!> C_FUNLOC(X) determines the C address of the argument.
!> The return value is of type C_FUNPTR and contains the C address of the argument.
!> Fortran 2003 and later
intrinsic function C_FUNLOC(X)
end function

!> C_LOC(X) determines the C address of the argument.
!> The return value is of type C_PTR and contains the C address of the argument.
!> Fortran 2003 and later
intrinsic function C_LOC(X)
end function

!> C_SIZEOF(X) calculates the number of bytes of storage the expression X occupies.
!> The return value is of type integer and of the system-dependent kind C_SIZE_T (from the ISO_C_BINDING module). Its value is the number of bytes occupied by the argument. If the argument has the POINTER attribute, the number of bytes of the storage area pointed to is returned. If the argument is of a derived type with POINTER or ALLOCATABLE components, the return value does not account for the sizes of the data pointed to by these components.
!> Fortran 2008
intrinsic function C_SIZEOF(X)
end function

!> CEILING(A) returns the least integer greater than or equal to A.
!> The return value is of type INTEGER(KIND) if KIND is present and a default-kind INTEGER otherwise.
!> Fortran 95 and later
intrinsic function CEILING(A [, KIND])
end function

!> CHAR(I [, KIND]) returns the character represented by the integer I.
!> The return value is of type CHARACTER(1)
!> Fortran 77 and later
intrinsic function CHAR(I [, KIND])
end function

!> Change current working directory to a specified path. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> GNU extension
subroutine CHDIR(NAME [, STATUS])
end subroutine

!> CHMOD changes the permissions of a file. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> In either syntax, STATUS is set to 0 on success and nonzero otherwise.
!> GNU extension
subroutine CHMOD(NAME, MODE[, STATUS])
end subroutine

!> CMPLX(X [, Y [, KIND]]) returns a complex number where X is converted to the real component. If Y is present it is converted to the imaginary component. If Y is not present then the imaginary component is set to 0.0. If X is complex then Y must not be present.
!> The return value is of COMPLEX type, with a kind equal to KIND if it is specified. If KIND is not specified, the result is of the default COMPLEX kind, regardless of the kinds of X and Y.
!> Fortran 77 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function CMPLX(X [, Y [, KIND]])
end function

!> CO_BROADCAST copies the value of argument A on the image with image index SOURCE_IMAGE to all images in the current team. A becomes defined as if by intrinsic assignment. If the execution was successful and STAT is present, it is assigned the value zero. If the execution failed, STAT gets assigned a nonzero value and, if present, ERRMSG gets assigned a value describing the occurred error.
!> Technical Specification (TS) 18508 or later
subroutine CO_BROADCAST(A, SOURCE_IMAGE [, STAT, ERRMSG])
end subroutine

!> CO_MAX determines element-wise the maximal value of A on all images of the current team. If RESULT_IMAGE is present, the maximum values are returned in A on the specified image only and the value of A on the other images become undefined. If RESULT_IMAGE is not present, the value is returned on all images. If the execution was successful and STAT is present, it is assigned the value zero. If the execution failed, STAT gets assigned a nonzero value and, if present, ERRMSG gets assigned a value describing the occurred error.
!> Technical Specification (TS) 18508 or later
subroutine CO_MAX(A [, RESULT_IMAGE, STAT, ERRMSG])
end subroutine

!> CO_MIN determines element-wise the minimal value of A on all images of the current team. If RESULT_IMAGE is present, the minimal values are returned in A on the specified image only and the value of A on the other images become undefined. If RESULT_IMAGE is not present, the value is returned on all images. If the execution was successful and STAT is present, it is assigned the value zero. If the execution failed, STAT gets assigned a nonzero value and, if present, ERRMSG gets assigned a value describing the occurred error.
!> Technical Specification (TS) 18508 or later
subroutine CO_MIN(A [, RESULT_IMAGE, STAT, ERRMSG])
end subroutine

!> CO_REDUCE determines element-wise the reduction of the value of A on all images of the current team. The pure function passed as OPERATION is used to pairwise reduce the values of A by passing either the value of A of different images or the result values of such a reduction as argument. If A is an array, the deduction is done element wise. If RESULT_IMAGE is present, the result values are returned in A on the specified image only and the value of A on the other images become undefined. If RESULT_IMAGE is not present, the value is returned on all images. If the execution was successful and STAT is present, it is assigned the value zero. If the execution failed, STAT gets assigned a nonzero value and, if present, ERRMSG gets assigned a value describing the occurred error.
!> Technical Specification (TS) 18508 or later
subroutine CO_REDUCE(A, OPERATION, [, RESULT_IMAGE, STAT, ERRMSG])
end subroutine

!> CO_SUM sums up the values of each element of A on all images of the current team. If RESULT_IMAGE is present, the summed-up values are returned in A on the specified image only and the value of A on the other images become undefined. If RESULT_IMAGE is not present, the value is returned on all images. If the execution was successful and STAT is present, it is assigned the value zero. If the execution failed, STAT gets assigned a nonzero value and, if present, ERRMSG gets assigned a value describing the occurred error.
!> Technical Specification (TS) 18508 or later
subroutine CO_SUM(A [, RESULT_IMAGE, STAT, ERRMSG])
end subroutine

!> COMMAND_ARGUMENT_COUNT returns the number of arguments passed on the command line when the containing program was invoked.
!> The return value is an INTEGER of default kind.
!> Fortran 2003 and later
integer function COMMAND_ARGUMENT_COUNT()
end function

!> COMPILER_OPTIONS returns a string with the options used for compiling.
!> The return value is a default-kind string with system-dependent length. It contains the compiler flags used to compile the file that called the COMPILER_OPTIONS intrinsic.
!> Fortran 2008
intrinsic function COMPILER_OPTIONS()
end function

!> COMPILER_VERSION returns a string with the name and the version of the compiler.
!> The return value is a default-kind string with system-dependent length. It contains the name of the compiler and its version number.
!> Fortran 2008
intrinsic function COMPILER_VERSION()
end function

!> COMPLEX(X, Y) returns a complex number where X is converted to the real component and Y is converted to the imaginary component.
!> If X and Y are both of INTEGER type, then the return value is of default COMPLEX type. If X and Y are of REAL type, or one is of REAL type and one is of INTEGER type, then the return value is of COMPLEX type with a kind equal to that of the REAL argument with the highest precision.
!> GNU extension
intrinsic function COMPLEX(X, Y)
end function

!> CONJG(Z) returns the conjugate of Z. If Z is (x, y) then the result is (x, -y)
!> The return value is of type COMPLEX.
!> Fortran 77 and later, has an overload that is a GNU extension
intrinsic function CONJG(Z)
end function

!> COS(X) computes the cosine of X.
!> The return value is of the same type and kind as X. The real part of the result is in radians. If X is of the type REAL, the return value lies in the range -1 \leq \cos (x) \leq 1.
!> Fortran 77 and later, has overloads that are GNU extensions
intrinsic function COS(X)
end function

!> COSD(X) computes the cosine of X in degrees.
!> The return value is of the same type and kind as X and lies in the range -1 \leq \cosd (x) \leq 1.
!> Fortran 2023
intrinsic function COSD(X)
end function

!> COSH(X) computes the hyperbolic cosine of X.
!> The return value has same type and kind as X. If X is complex, the imaginary part of the result is in radians. If X is REAL, the return value has a lower bound of one, \cosh (x) \geq 1.
!> Fortran 77 and later, for a complex argument Fortran 2008 or later
intrinsic function COSH(X)
end function

!> Returns the shape of the cobounds of a coarray.
!> Fortran 2018
intrinsic function COSHAPE(COARRAY [, KIND])
end function

!> COSPI(X) computes \cos(\pi x) without performing an explicit multiplication by \pi. This is achieved through argument reduction where x = n + r with n an integer and 0 \leq r \le 1. Due to the properties of floating-point arithmetic, the useful range for X is defined by ABS(X) <= REAL(2,KIND(X))**DIGITS(X).
!> The return value is of the same type and kind as X. The result is in half-revolutions and satisfies -1 \leq \cospi (x) \leq 1.
!> Fortran 2023
intrinsic function COSPI(X)
end function

!> COTAN(X) computes the cotangent of X. Equivalent to COS(x) divided by SIN(x), or 1 / TAN(x). This function is for compatibility only and should be avoided in favor of standard constructs wherever possible.
!> The return value has same type and kind as X, and its value is in radians.
!> GNU extension, enabled with -fdec-math.
intrinsic function COTAN(X)
end function

!> COTAND(X) computes the cotangent of X in degrees. Equivalent to COSD(x) divided by SIND(x), or 1 / TAND(x).
!> The return value has same type and kind as X, and its value is in degrees.
!> GNU extension. This function is for compatibility only and should be avoided in favor of standard constructs wherever possible.
intrinsic function COTAND(X)
end function

!> Counts the number of .TRUE. elements in a logical MASK, or, if the DIM argument is supplied, counts the number of elements along each row of the array in the DIM direction. If the array has zero size, or all of the elements of MASK are .FALSE., then the result is 0.
!> The return value is of type INTEGER and of kind KIND. If KIND is absent, the return value is of default integer kind. If DIM is present, the result is an array with a rank one less than the rank of ARRAY, and a size corresponding to the shape of ARRAY with the DIM dimension removed.
!> Fortran 90 and later, with KIND argument Fortran 2003 and later
intrinsic function COUNT(MASK [, DIM, KIND])
end function

!> Returns a REAL value representing the elapsed CPU time in seconds. This is useful for testing segments of code to determine execution time. If a time source is available, time is reported with microsecond resolution. If no time source is available, TIME is set to -1.0. Note that TIME may contain a system-dependent arbitrary offset and may not start with 0.0. For CPU_TIME, the absolute value is meaningless; only differences between subsequent calls to this subroutine, as shown in the example below, should be used.
!> None
!> Fortran 95 and later
subroutine CPU_TIME(TIME)
end subroutine

!> CSHIFT(ARRAY, SHIFT [, DIM]) performs a circular shift on elements of ARRAY along the dimension of DIM. If DIM is omitted it is taken to be 1. DIM is a scalar of type INTEGER in the range of 1 \leq DIM \leq n) where n is the rank of ARRAY. If the rank of ARRAY is one, then all elements of ARRAY are shifted by SHIFT places. If rank is greater than one, then all complete rank one sections of ARRAY along the given dimension are shifted. Elements shifted out one end of each rank one section are shifted back in the other end.
!> Returns an array of same type and rank as the ARRAY argument.
!> Fortran 90 and later
intrinsic function CSHIFT(ARRAY, SHIFT [, DIM])
end function

!> CTIME converts a system time value, such as returned by TIME8 — Time function (64-bit), to a string. The output is of the form ‘Sat Aug 19 18:13:14 1995’. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> The converted date and time as a string.
!> GNU extension
subroutine CTIME(TIME, RESULT)
end subroutine
