!> Returns the lower bounds of an array, or a single lower bound along the DIM dimension.
!> The return value is of type INTEGER and of kind KIND. If KIND is absent, the return value is of default integer kind. If DIM is absent, the result is an array of the lower bounds of ARRAY. If DIM is present, the result is a scalar corresponding to the lower bound of the array along that dimension. If ARRAY is an expression rather than a whole array or array structure component, or if it has a zero extent along the relevant dimension, the lower bound is taken to be 1.
!> Fortran 90 and later, with KIND argument Fortran 2003 and later
intrinsic function LBOUND(ARRAY [, DIM [, KIND]])
end function

!> Returns the lower bounds of a coarray, or a single lower cobound along the DIM codimension.
!> The return value is of type INTEGER and of kind KIND. If KIND is absent, the return value is of default integer kind. If DIM is absent, the result is an array of the lower cobounds of COARRAY. If DIM is present, the result is a scalar corresponding to the lower cobound of the array along that codimension.
!> Fortran 2008 and later
intrinsic function LCOBOUND(COARRAY [, DIM [, KIND]])
end function

!> LEADZ returns the number of leading zero bits of an integer.
!> The type of the return value is the default INTEGER. If all the bits of I are zero, the result value is BIT_SIZE(I).
!> Fortran 2008 and later
intrinsic function LEADZ(I)
end function

!> Returns the length of a character string. If STRING is an array, the length of an element of STRING is returned. Note that STRING need not be defined when this intrinsic is invoked, since only the length, not the content, of STRING is needed.
!> The return value is of type INTEGER and of kind KIND. If KIND is absent, the return value is of default integer kind.
!> Fortran 77 and later, with KIND argument Fortran 2003 and later
intrinsic function LEN(STRING [, KIND])
end function

!> Returns the length of a character string, ignoring any trailing blanks.
!> The return value is of type INTEGER and of kind KIND. If KIND is absent, the return value is of default integer kind.
!> Fortran 90 and later, with KIND argument Fortran 2003 and later
intrinsic function LEN_TRIM(STRING [, KIND])
end function

!> Determines whether one string is lexically greater than or equal to another string, where the two strings are interpreted as containing ASCII character codes. If the String A and String B are not the same length, the shorter is compared as if spaces were appended to it to form a value that has the same length as the longer. In general, the lexical comparison intrinsics LGE, LGT, LLE, and LLT differ from the corresponding intrinsic operators .GE., .GT., .LE., and .LT., in that the latter use the processor’s character ordering (which is not ASCII on some targets), whereas the former always use the ASCII ordering.
!> Returns .TRUE. if STRING_A >= STRING_B, and .FALSE. otherwise, based on the ASCII ordering.
!> Fortran 77 and later
intrinsic function LGE(STRING_A, STRING_B)
end function

!> Determines whether one string is lexically greater than another string, where the two strings are interpreted as containing ASCII character codes. If the String A and String B are not the same length, the shorter is compared as if spaces were appended to it to form a value that has the same length as the longer. In general, the lexical comparison intrinsics LGE, LGT, LLE, and LLT differ from the corresponding intrinsic operators .GE., .GT., .LE., and .LT., in that the latter use the processor’s character ordering (which is not ASCII on some targets), whereas the former always use the ASCII ordering.
!> Returns .TRUE. if STRING_A > STRING_B, and .FALSE. otherwise, based on the ASCII ordering.
!> Fortran 77 and later
intrinsic function LGT(STRING_A, STRING_B)
end function

!> Makes a (hard) link from file PATH1 to PATH2. A null character (CHAR(0)) can be used to mark the end of the names in PATH1 and PATH2; otherwise, trailing blanks in the file names are ignored. If the STATUS argument is supplied, it contains 0 on success or a nonzero error code upon return; see link(2). This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> GNU extension
subroutine LINK(PATH1, PATH2 [, STATUS])
end subroutine

!> Determines whether one string is lexically less than or equal to another string, where the two strings are interpreted as containing ASCII character codes. If the String A and String B are not the same length, the shorter is compared as if spaces were appended to it to form a value that has the same length as the longer. In general, the lexical comparison intrinsics LGE, LGT, LLE, and LLT differ from the corresponding intrinsic operators .GE., .GT., .LE., and .LT., in that the latter use the processor’s character ordering (which is not ASCII on some targets), whereas the former always use the ASCII ordering.
!> Returns .TRUE. if STRING_A <= STRING_B, and .FALSE. otherwise, based on the ASCII ordering.
!> Fortran 77 and later
intrinsic function LLE(STRING_A, STRING_B)
end function

!> Determines whether one string is lexically less than another string, where the two strings are interpreted as containing ASCII character codes. If the String A and String B are not the same length, the shorter is compared as if spaces were appended to it to form a value that has the same length as the longer. In general, the lexical comparison intrinsics LGE, LGT, LLE, and LLT differ from the corresponding intrinsic operators .GE., .GT., .LE., and .LT., in that the latter use the processor’s character ordering (which is not ASCII on some targets), whereas the former always use the ASCII ordering.
!> Returns .TRUE. if STRING_A < STRING_B, and .FALSE. otherwise, based on the ASCII ordering.
!> Fortran 77 and later
intrinsic function LLT(STRING_A, STRING_B)
end function

!> Returns the length of a character string, ignoring any trailing blanks. This is identical to the standard LEN_TRIM intrinsic, and is only included for backwards compatibility.
!> The return value is of INTEGER(kind=4) type.
!> GNU extension
intrinsic function LNBLNK(STRING)
end function

!> LOC(X) returns the address of X as an integer.
!> The return value is of type INTEGER, with a KIND corresponding to the size (in bytes) of a memory address on the target machine.
!> GNU extension
intrinsic function LOC(X)
end function

!> LOG(X) computes the natural logarithm of X, i.e. the logarithm to the base e.
!> The return value is of type REAL or COMPLEX. The kind type parameter is the same as X. If X is COMPLEX, the imaginary part \omega is in the range -\pi < \omega \leq \pi.
!> Fortran 77 and later, has GNU extensions
intrinsic function LOG(X)
end function

!> LOG10(X) computes the base 10 logarithm of X.
!> The return value is of type REAL or COMPLEX. The kind type parameter is the same as X.
!> Fortran 77 and later
intrinsic function LOG10(X)
end function

!> LOG_GAMMA(X) computes the natural logarithm of the absolute value of the Gamma (\Gamma) function.
!> The return value is of type REAL of the same kind as X.
!> Fortran 2008 and later
intrinsic function LOG_GAMMA(X)
end function

!> Converts one kind of LOGICAL variable to another.
!> The return value is a LOGICAL value equal to L, with a kind corresponding to KIND, or of the default logical kind if KIND is not given.
!> Fortran 90 and later
logical function LOGICAL(L [, KIND])
end function

!> LSHIFT returns a value corresponding to I with all of the bits shifted left by SHIFT places. SHIFT shall be nonnegative and less than or equal to BIT_SIZE(I), otherwise the result value is undefined. Bits shifted out from the left end are lost; zeros are shifted in from the opposite end. This function has been superseded by the ISHFT intrinsic, which is standard in Fortran 95 and later, and the SHIFTL intrinsic, which is standard in Fortran 2008 and later.
!> The return value is of type INTEGER and of the same kind as I.
!> GNU extension
intrinsic function LSHIFT(I, SHIFT)
end function

!> LSTAT is identical to STAT — Get file status, except that if path is a symbolic link, then the operation is performed on the link itself, not the file that it refers to. The elements in VALUES are the same as described by STAT — Get file status. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> GNU extension
subroutine LSTAT(NAME, VALUES [, STATUS])
end subroutine

!> Given a system time value TIME (as provided by the TIME — Time function intrinsic), fills VALUES with values extracted from it appropriate to the local time zone using localtime(3). This intrinsic routine is provided for backwards compatibility with GNU Fortran 77. In new code, programmers should consider the use of the DATE_AND_TIME — Date and time subroutine intrinsic defined by the Fortran 95 standard.
!> The elements of VALUES are assigned as follows: Seconds after the minute, range 0–59 or 0–61 to allow for leap seconds Minutes after the hour, range 0–59 Hours past midnight, range 0–23 Day of month, range 1–31 Number of months since January, range 0–11 Years since 1900 Number of days since Sunday, range 0–6 Days since January 1, range 0–365 Daylight savings indicator: positive if daylight savings is in effect, zero if not, and negative if the information is not available.
!> GNU extension
subroutine LTIME(TIME, VALUES)
end subroutine
