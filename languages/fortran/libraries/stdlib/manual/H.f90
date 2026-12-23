!> Retrieves the host name of the system on which the program is running. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> In either syntax, NAME is set to the current hostname if it can be obtained, or to a blank string otherwise.
!> GNU extension
subroutine HOSTNM(C [, STATUS])
end subroutine

!> HUGE(X) returns the largest number that is not an infinity in the model of the type of X.
!> The return value is of the same type and kind as X
!> Fortran 90 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function HUGE(X)
end function

!> HYPOT(X,Y) is the Euclidean distance function. It is equal to \sqrt{X^2 + Y^2}, without undue underflow or overflow.
!> The return value has the same type and kind type parameter as X.
!> Fortran 2008 and later
intrinsic function HYPOT(X, Y)
end function
