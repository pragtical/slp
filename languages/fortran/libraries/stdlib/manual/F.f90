!> FDATE(DATE) returns the current date (using the same format as CTIME — Convert a time into a string) in DATE. It is equivalent to CALL CTIME(DATE, TIME()). This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> The current date and time as a string.
!> GNU extension
subroutine FDATE(DATE)
end subroutine

!> Read a single character in stream mode from stdin by bypassing normal formatted output. Stream I/O should not be mixed with normal record-oriented (formatted or unformatted) I/O on the same unit; the results are unpredictable. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit. Note that the FGET intrinsic is provided for backwards compatibility with g77. GNU Fortran provides the Fortran 2003 Stream facility. Programmers should consider the use of new stream IO feature in new code for future portability. See also Fortran 2003 status.
!> GNU extension
subroutine FGET(C [, STATUS])
end subroutine

!> Read a single character in stream mode by bypassing normal formatted output. Stream I/O should not be mixed with normal record-oriented (formatted or unformatted) I/O on the same unit; the results are unpredictable. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit. Note that the FGET intrinsic is provided for backwards compatibility with g77. GNU Fortran provides the Fortran 2003 Stream facility. Programmers should consider the use of new stream IO feature in new code for future portability. See also Fortran 2003 status.
!> GNU extension
subroutine FGETC(UNIT, C [, STATUS])
end subroutine

!> Determines the location of the element in the array with the value given in the VALUE argument, or, if the DIM argument is supplied, determines the locations of the elements equal to the VALUE argument element along each row of the array in the DIM direction. If MASK is present, only the elements for which MASK is .TRUE. are considered. If more than one element in the array has the value VALUE, the location returned is that of the first such element in array element order if the BACK is not present or if it is .FALSE.. If BACK is true, the location returned is that of the last such element. If the array has zero size, or all of the elements of MASK are .FALSE., then the result is an array of zeroes. Similarly, if DIM is supplied and all of the elements of MASK along a given row are zero, the result value for that row is zero.
!> If DIM is absent, the result is a rank-one array with a length equal to the rank of ARRAY. If DIM is present, the result is an array with a rank one less than the rank of ARRAY, and a size corresponding to the size of ARRAY with the DIM dimension removed. If DIM is present and ARRAY has a rank of one, the result is a scalar. If the optional argument KIND is present, the result is an integer of kind KIND, otherwise it is of default kind.
!> Fortran 2008 and later
intrinsic function FINDLOC(ARRAY, VALUE, DIM [, MASK] [,KIND] [,BACK])
end function

!> FLOOR(A) returns the greatest integer less than or equal to A.
!> The return value is of type INTEGER(KIND) if KIND is present and of default-kind INTEGER otherwise.
!> Fortran 95 and later
intrinsic function FLOOR(A [, KIND])
end function

!> Flushes Fortran unit(s) currently open for output. Without the optional argument, all units are flushed, otherwise just the unit specified.
!> GNU extension
subroutine FLUSH(UNIT)
end subroutine

!> FNUM(UNIT) returns the POSIX file descriptor number corresponding to the open Fortran I/O unit UNIT.
!> The return value is of type INTEGER
!> GNU extension
intrinsic function FNUM(UNIT)
end function

!> Write a single character in stream mode to stdout by bypassing normal formatted output. Stream I/O should not be mixed with normal record-oriented (formatted or unformatted) I/O on the same unit; the results are unpredictable. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit. Note that the FGET intrinsic is provided for backwards compatibility with g77. GNU Fortran provides the Fortran 2003 Stream facility. Programmers should consider the use of new stream IO feature in new code for future portability. See also Fortran 2003 status.
!> GNU extension
subroutine FPUT(C [, STATUS])
end subroutine

!> Write a single character in stream mode by bypassing normal formatted output. Stream I/O should not be mixed with normal record-oriented (formatted or unformatted) I/O on the same unit; the results are unpredictable. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit. Note that the FGET intrinsic is provided for backwards compatibility with g77. GNU Fortran provides the Fortran 2003 Stream facility. Programmers should consider the use of new stream IO feature in new code for future portability. See also Fortran 2003 status.
!> GNU extension
subroutine FPUTC(UNIT, C [, STATUS])
end subroutine

!> FRACTION(X) returns the fractional part of the model representation of X.
!> The return value is of the same type and kind as the argument. The fractional part of the model representation of X is returned; it is X * REAL(RADIX(X))**(-EXPONENT(X)).
!> Fortran 90 and later
intrinsic function FRACTION(X)
end function

!> Frees memory previously allocated by MALLOC. The FREE intrinsic is an extension intended to be used with Cray pointers, and is provided in GNU Fortran to allow user to compile legacy code. For new code using Fortran 95 pointers, the memory de-allocation intrinsic is DEALLOCATE.
!> None
!> GNU extension
subroutine FREE(PTR)
end subroutine

!> Moves UNIT to the specified OFFSET. If WHENCE is set to 0, the OFFSET is taken as an absolute value SEEK_SET, if set to 1, OFFSET is taken to be relative to the current position SEEK_CUR, and if set to 2 relative to the end of the file SEEK_END. On error, STATUS is set to a nonzero value. If STATUS the seek fails silently. This intrinsic routine is not fully backwards compatible with g77. In g77, the FSEEK takes a statement label instead of a STATUS variable. If FSEEK is used in old code, change CALL FSEEK(UNIT, OFFSET, WHENCE, *label) to INTEGER :: status CALL FSEEK(UNIT, OFFSET, WHENCE, status) IF (status /= 0) GOTO label Please note that GNU Fortran provides the Fortran 2003 Stream facility. Programmers should consider the use of new stream IO feature in new code for future portability. See also Fortran 2003 status.
!> GNU extension
subroutine FSEEK(UNIT, OFFSET, WHENCE[, STATUS])
end subroutine

!> FSTAT is identical to STAT — Get file status, except that information about an already opened file is obtained. The elements in VALUES are the same as described by STAT — Get file status. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> GNU extension
subroutine FSTAT(UNIT, VALUES [, STATUS])
end subroutine

!> Retrieves the current position within an open file. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> In either syntax, OFFSET is set to the current offset of unit number UNIT, or to -1 if the unit is not currently open.
!> GNU extension
subroutine FTELL(UNIT, OFFSET)
end subroutine
