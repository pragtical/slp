!> TAN(X) computes the tangent of X.
!> The return value has same type and kind as X, and its value is in radians.
!> Fortran 77 and later, for a complex argument Fortran 2008 or later
intrinsic function TAN(X)
end function

!> TAND(X) computes the tangent of X in degrees.
!> The return value has same type and kind as X.
!> Fortran 2023
intrinsic function TAND(X)
end function

!> TANH(X) computes the hyperbolic tangent of X.
!> The return value has same type and kind as X. If X is complex, the imaginary part of the result is in radians. If X is REAL, the return value lies in the range - 1 \leq tanh(x) \leq 1 .
!> Fortran 77 and later, for a complex argument Fortran 2008 or later
intrinsic function TANH(X)
end function

!> TANPI(X) computes \tan(\pi x) without performing an explicit multiplication by \pi. This is achieved through argument reduction where |x| = n + r with n an integer and 0 \leq r \le 1. Due to the properties of floating-point arithmetic, the useful range for X is defined by ABS(X) <= REAL(2,KIND(X))**DIGITS(X).
!> The return value is of the same type and kind as X.
!> Fortran 2023
intrinsic function TANPI(X)
end function

!> Returns the team id for the given TEAM as assigned by FORM TEAM. If TEAM is absent, returns the team number of the current team.
!> Default integer. The id as given in a call FORM TEAM. Applying TEAM_NUMBER to the initial team will result in -1 to be returned. Returns the id of the current team, if TEAM is null.
!> Fortran 2018 and later.
intrinsic function TEAM_NUMBER()
end function

!> Returns the cosubscript for this image.
!> Default integer. If COARRAY is not present, it is scalar; if TEAM is not present, its value is the image index on the invoking image for the current team; if TEAM is present, returns the image index of the invoking image as given to the FORM TEAM (..., NEW_INDEX=..) call, or a implementation specific unique number, when NEW_INDEX= was absent from FORM TEAM. Otherwise when the COARRAY is present, if DIM is not present, a rank-1 array with corank elements is returned, containing the cosubscripts for COARRAY specifying the invoking image (in the team when TEAM is present). If DIM is present, a scalar is returned, with the value of the DIM element of THIS_IMAGE(COARRAY).
!> Fortran 2008 and later. With TEAM argument, Fortran 2018 or later
intrinsic function THIS_IMAGE([TEAM])
end function

!> Returns the current time encoded as an integer (in the manner of the function time(3) in the C standard library). This value is suitable for passing to CTIME — Convert a time into a string, GMTIME — Convert time to GMT info, and LTIME — Convert time to local time info. This intrinsic is not fully portable, such as to systems with 32-bit INTEGER types but supporting times wider than 32 bits. Therefore, the values returned by this intrinsic might be, or become, negative, or numerically less than previous values, during a single run of the compiled program. See TIME8 — Time function (64-bit), for information on a similar intrinsic that might be portable to more GNU Fortran implementations, though to fewer Fortran compilers.
!> The return value is a scalar of type INTEGER(4).
!> GNU extension
intrinsic function TIME()
end function

!> Returns the current time encoded as an integer (in the manner of the function time(3) in the C standard library). This value is suitable for passing to CTIME — Convert a time into a string, GMTIME — Convert time to GMT info, and LTIME — Convert time to local time info. Warning: this intrinsic does not increase the range of the timing values over that returned by time(3). On a system with a 32-bit time(3), TIME8 returns a 32-bit value, even though it is converted to a 64-bit INTEGER(8) value. That means overflows of the 32-bit value can still occur. Therefore, the values returned by this intrinsic might be or become negative or numerically less than previous values during a single run of the compiled program.
!> The return value is a scalar of type INTEGER(8).
!> GNU extension
intrinsic function TIME8()
end function

!> TINY(X) returns the smallest positive (non zero) number in the model of the type of X.
!> The return value is of the same type and kind as X
!> Fortran 90 and later
intrinsic function TINY(X)
end function

!> TRAILZ returns the number of trailing zero bits of an integer.
!> The type of the return value is the default INTEGER. If all the bits of I are zero, the result value is BIT_SIZE(I).
!> Fortran 2008 and later
intrinsic function TRAILZ(I)
end function

!> Interprets the bitwise representation of SOURCE in memory as if it is the representation of a variable or array of the same type and type parameters as MOLD. This is approximately equivalent to the C concept of casting one type to another.
!> The result has the same type as MOLD, with the bit level representation of SOURCE. If SIZE is present, the result is a one-dimensional array of length SIZE. If SIZE is absent but MOLD is an array (of any size or shape), the result is a one- dimensional array of the minimum length needed to contain the entirety of the bitwise representation of SOURCE. If SIZE is absent and MOLD is a scalar, the result is a scalar. If the bitwise representation of the result is longer than that of SOURCE, then the leading bits of the result correspond to those of SOURCE and any trailing bits are filled arbitrarily. When the resulting bit representation does not correspond to a valid representation of a variable of the same type as MOLD, the results are undefined, and subsequent operations on the result cannot be guaranteed to produce sensible behavior. For example, it is possible to create LOGICAL variables for which VAR and .NOT.VAR both appear to be true.
!> Fortran 90 and later
intrinsic function TRANSFER(SOURCE, MOLD[, SIZE])
end function

!> Transpose an array of rank two. Element (i, j) of the result has the value MATRIX(j, i), for all i, j.
!> The result has the same type as MATRIX, and has shape (/ m, n /) if MATRIX has shape (/ n, m /).
!> Fortran 90 and later
intrinsic function TRANSPOSE(MATRIX)
end function

!> Removes trailing blank characters of a string.
!> A scalar of type CHARACTER that is the length of STRING less the number of trailing blanks.
!> Fortran 90 and later
intrinsic function TRIM(STRING)
end function

!> Get the name of a terminal device. For more information, see ttyname(3). This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> GNU extension
subroutine TTYNAM(UNIT, NAME)
end subroutine
