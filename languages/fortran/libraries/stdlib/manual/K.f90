!> Sends the signal specified by SIG to the process PID. See kill(2). This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> GNU extension
subroutine KILL(PID, SIG [, STATUS])
end subroutine

!> KIND(X) returns the kind value of the entity X.
!> The return value is a scalar of type INTEGER and of the default integer kind.
!> Fortran 95 and later
intrinsic function KIND(X)
end function
