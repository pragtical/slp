!> Verifies that all the characters in STRING belong to the set of characters in SET. If BACK is either absent or equals FALSE, this function returns the position of the leftmost character of STRING that is not in SET. If BACK equals TRUE, the rightmost position is returned. If all characters of STRING are found in SET, the result is zero.
!> The return value is of type INTEGER and of kind KIND. If KIND is absent, the return value is of default integer kind.
!> Fortran 90 and later, with KIND argument Fortran 2003 and later
intrinsic function VERIFY(STRING, SET[, BACK [, KIND]])
end function
