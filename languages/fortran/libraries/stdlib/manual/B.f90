!> BACKTRACE shows a backtrace at an arbitrary place in user code. Program execution continues normally afterwards. The backtrace information is printed to the unit corresponding to ERROR_UNIT in ISO_FORTRAN_ENV.
!> GNU extension
subroutine BACKTRACE()
end subroutine

!> BESSEL_J0(X) computes the Bessel function of the first kind of order 0 of X. This function is available under the name BESJ0 as a GNU extension.
!> The return value is of type REAL and lies in the range - 0.4027... \leq Bessel (0,x) \leq 1. It has the same kind as X.
!> Fortran 2008 and later
intrinsic function BESSEL_J0(X)
end function

!> BESSEL_J1(X) computes the Bessel function of the first kind of order 1 of X. This function is available under the name BESJ1 as a GNU extension.
!> The return value is of type REAL and lies in the range - 0.5818... \leq Bessel (0,x) \leq 0.5818 . It has the same kind as X.
!> Fortran 2008
intrinsic function BESSEL_J1(X)
end function

!> BESSEL_JN(N, X) computes the Bessel function of the first kind of order N of X. This function is available under the name BESJN as a GNU extension. If N and X are arrays, their ranks and shapes shall conform. BESSEL_JN(N1, N2, X) returns an array with the Bessel functions of the first kind of the orders N1 to N2.
!> The return value is a scalar of type REAL. It has the same kind as X.
!> Fortran 2008 and later, negative N is allowed as GNU extension
intrinsic function BESSEL_JN(N, X)
end function

!> BESSEL_Y0(X) computes the Bessel function of the second kind of order 0 of X. This function is available under the name BESY0 as a GNU extension.
!> The return value is of type REAL. It has the same kind as X.
!> Fortran 2008 and later
intrinsic function BESSEL_Y0(X)
end function

!> BESSEL_Y1(X) computes the Bessel function of the second kind of order 1 of X. This function is available under the name BESY1 as a GNU extension.
!> The return value is of type REAL. It has the same kind as X.
!> Fortran 2008 and later
intrinsic function BESSEL_Y1(X)
end function

!> BESSEL_YN(N, X) computes the Bessel function of the second kind of order N of X. This function is available under the name BESYN as a GNU extension. If N and X are arrays, their ranks and shapes shall conform. BESSEL_YN(N1, N2, X) returns an array with the Bessel functions of the first kind of the orders N1 to N2.
!> The return value is a scalar of type REAL. It has the same kind as X.
!> Fortran 2008 and later, negative N is allowed as GNU extension
intrinsic function BESSEL_YN(N, X)
end function

!> Determines whether an integral is a bitwise greater than or equal to another.
!> The return value is of type LOGICAL and of the default kind.
!> Fortran 2008 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function BGE(I, J)
end function

!> Determines whether an integral is a bitwise greater than another.
!> The return value is of type LOGICAL and of the default kind.
!> Fortran 2008 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function BGT(I, J)
end function

!> BIT_SIZE(I) returns the number of bits (for integers, the precision plus the sign bit) represented by the type of I. The result of BIT_SIZE(I) is independent of the actual value of I.
!> The return value is of type INTEGER
!> Fortran 90 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function BIT_SIZE(I)
end function

!> Determines whether an integral is a bitwise less than or equal to another.
!> The return value is of type LOGICAL and of the default kind.
!> Fortran 2008 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function BLE(I, J)
end function

!> Determines whether an integral is a bitwise less than another.
!> The return value is of type LOGICAL and of the default kind.
!> Fortran 2008 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function BLT(I, J)
end function

!> BTEST(I,POS) returns logical .TRUE. if the bit at POS in I is set. The counting of the bits starts at 0.
!> The return value is of type LOGICAL
!> Fortran 90 and later, has overloads that are GNU extensions; extension for UNSIGNED (see Unsigned integers)
intrinsic function BTEST(I, POS)
end function
