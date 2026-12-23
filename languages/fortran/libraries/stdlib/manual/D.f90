!> DATE_AND_TIME(DATE, TIME, ZONE, VALUES) gets the corresponding date and time information from the real-time system clock. DATE is INTENT(OUT) and of the form ccyymmdd. TIME is INTENT(OUT) and of the form hhmmss.sss. ZONE is INTENT(OUT) and of the form (+-)hhmm, representing the difference with respect to Coordinated Universal Time (UTC). Unavailable time and date parameters return blanks. VALUES is INTENT(OUT) and provides the following: VALUES(1): The year, including the century VALUES(2): The month of the year VALUES(3): The day of the month VALUES(4): The time difference from UTC in minutes VALUES(5): The hour of the day VALUES(6): The minutes of the hour VALUES(7): The seconds of the minute VALUES(8): The milliseconds of the second
!> None
!> Fortran 90 and later
subroutine DATE_AND_TIME([DATE, TIME, ZONE, VALUES])
end subroutine

!> DBLE(A) Converts A to double precision real type.
!> The return value is of type double precision real.
!> Fortran 77 and later
intrinsic function DBLE(A)
end function

!> DCMPLX(X [,Y]) returns a double complex number where X is converted to the real component. If Y is present it is converted to the imaginary component. If Y is not present then the imaginary component is set to 0.0. If X is complex then Y must not be present.
!> The return value is of type COMPLEX(8)
!> GNU extension
intrinsic function DCMPLX(X [, Y])
end function

!> DIGITS(X) returns the number of significant binary digits of the internal model representation of X. For example, on a system using a 32-bit floating point representation, a default real number would likely return 24.
!> The return value is of type INTEGER.
!> Fortran 90 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function DIGITS(X)
end function

!> DIM(X,Y) returns the difference X-Y if the result is positive; otherwise returns zero.
!> The return value is of type INTEGER or REAL. (As a GNU extension, kind is the largest kind of the actual arguments.)
!> Fortran 77 and later
intrinsic function DIM(X, Y)
end function

!> DOT_PRODUCT(VECTOR_A, VECTOR_B) computes the dot product multiplication of two vectors VECTOR_A and VECTOR_B. The two vectors may be either numeric or logical and must be arrays of rank one and of equal size. If the vectors are INTEGER, REAL or UNSIGNED, the result is SUM(VECTOR_A*VECTOR_B). If the vectors are COMPLEX, the result is SUM(CONJG(VECTOR_A)*VECTOR_B). If the vectors are LOGICAL, the result is ANY(VECTOR_A .AND. VECTOR_B). If one of VECTOR_A or VECTOR_B is UNSIGNED, the other one shall also be UNSIGNED.
!> If the arguments are numeric, the return value is a scalar of numeric type, INTEGER, REAL, COMPLEX or UNSIGNED. If the arguments are LOGICAL, the return value is .TRUE. or .FALSE..
!> Fortran 90 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function DOT_PRODUCT(VECTOR_A, VECTOR_B)
end function

!> DPROD(X,Y) returns the product X*Y.
!> The return value is of type REAL(8).
!> Fortran 77 and later
intrinsic function DPROD(X, Y)
end function

!> DREAL(Z) returns the real part of complex variable Z.
!> The return value is of type REAL(8).
!> GNU extension
intrinsic function DREAL(A)
end function

!> DSHIFTL(I, J, SHIFT) combines bits of I and J. The rightmost SHIFT bits of the result are the leftmost SHIFT bits of J, and the remaining bits are the rightmost bits of I.
!> The return value is the same type and type kind parameter as I or, if I is a BOZ constant, J.
!> Fortran 2008 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function DSHIFTL(I, J, SHIFT)
end function

!> DSHIFTR(I, J, SHIFT) combines bits of I and J. The leftmost SHIFT bits of the result are the rightmost SHIFT bits of I, and the remaining bits are the leftmost bits of J.
!> The return value is the same type and type kind parameter as I or, if I is a BOZ constant, J.
!> Fortran 2008 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function DSHIFTR(I, J, SHIFT)
end function

!> DTIME(VALUES, TIME) initially returns the number of seconds of runtime since the start of the process’s execution in TIME. VALUES returns the user and system components of this time in VALUES(1) and VALUES(2) respectively. TIME is equal to VALUES(1) + VALUES(2). Subsequent invocations of DTIME return values accumulated since the previous invocation. On some systems, the underlying timings are represented using types with sufficiently small limits that overflows (wrap around) are possible, such as 32-bit types. Therefore, the values returned by this intrinsic might be, or become, negative, or numerically less than previous values, during a single run of the compiled program. Please note that this implementation is thread safe if used within OpenMP directives, i.e., its state is consistent while called from multiple threads. However, if DTIME is called from multiple threads, the result is still the time since the last invocation. This may not give the intended results. If possible, use CPU_TIME instead. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit. VALUES and TIME are INTENT(OUT) and provide the following: VALUES(1): User time in seconds. VALUES(2): System time in seconds. TIME: Run time since start in seconds.
!> Elapsed time in seconds since the last invocation or since the start of program execution if not called before.
!> GNU extension
subroutine DTIME(VALUES, TIME)
end subroutine
