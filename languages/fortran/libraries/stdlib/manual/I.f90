!> IACHAR(C) returns the code for the ASCII character in the first character position of C.
!> The return value is of type INTEGER and of kind KIND. If KIND is absent, the return value is of default integer kind.
!> Fortran 95 and later, with KIND argument Fortran 2003 and later
intrinsic function IACHAR(C [, KIND])
end function

!> Reduces with bitwise AND the elements of ARRAY along dimension DIM if the corresponding element in MASK is TRUE.
!> The result is of the same type as ARRAY. If DIM is absent, a scalar with the bitwise ALL of all elements in ARRAY is returned. Otherwise, an array of rank n-1, where n equals the rank of ARRAY, and a shape similar to that of ARRAY with dimension DIM dropped is returned.
!> Fortran 2008 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function IALL(ARRAY[, MASK])
end function

!> Bitwise logical AND.
!> The return type is with the kind type parameter of the arguments. A boz-literal-constant is converted to an INTEGER or UNSIGNED with the kind type parameter of the other argument as-if a call to INT — Convert to integer type or UINT – Convert to UNSIGNED type, respectively, occurred.
!> Fortran 90 and later, with boz-literal-constant Fortran 2008 and later, has overloads that are GNU extensions. Extension for UNSIGNED (see Unsigned integers)
intrinsic function IAND(I, J)
end function

!> Reduces with bitwise OR (inclusive or) the elements of ARRAY along dimension DIM if the corresponding element in MASK is TRUE.
!> The result is of the same type as ARRAY. If DIM is absent, a scalar with the bitwise OR of all elements in ARRAY is returned. Otherwise, an array of rank n-1, where n equals the rank of ARRAY, and a shape similar to that of ARRAY with dimension DIM dropped is returned.
!> Fortran 2008 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function IANY(ARRAY[, MASK])
end function

!> IARGC returns the number of arguments passed on the command line when the containing program was invoked. This intrinsic routine is provided for backwards compatibility with GNU Fortran 77. In new code, programmers should consider the use of the COMMAND_ARGUMENT_COUNT — Get number of command line arguments intrinsic defined by the Fortran 2003 standard.
!> The number of command line arguments, type INTEGER(4).
!> GNU extension
intrinsic function IARGC()
end function

!> IBCLR returns the value of I with the bit at position POS set to zero.
!> The return value is of the same type as I.
!> Fortran 90 and later, has overloads that are GNU extensions. Extension for UNSIGNED (see Unsigned integers)
intrinsic function IBCLR(I, POS)
end function

!> IBITS extracts a field of length LEN from I, starting from bit position POS and extending left for LEN bits. The result is right-justified and the remaining bits are zeroed. The value of POS+LEN must be less than or equal to the value BIT_SIZE(I).
!> The return value is of type as I.
!> Fortran 90 and later, has overloads that are GNU extensions. Extension for UNSIGNED (see Unsigned integers)
intrinsic function IBITS(I, POS, LEN)
end function

!> IBSET returns the value of I with the bit at position POS set to one.
!> The return value is of the same type as I.
!> Fortran 90 and later, has overloads that are GNU extensions. Extension for UNSIGNED (see Unsigned integers)
intrinsic function IBSET(I, POS)
end function

!> ICHAR(C) returns the code for the character in the first character position of C in the system’s native character set. The correspondence between characters and their codes is not necessarily the same across different GNU Fortran implementations.
!> The return value is of type INTEGER and of kind KIND. If KIND is absent, the return value is of default integer kind.
!> Fortran 77 and later, with KIND argument Fortran 2003 and later
intrinsic function ICHAR(C [, KIND])
end function

!> IDATE(VALUES) Fills VALUES with the numerical values at the current local time. The day (in the range 1-31), month (in the range 1-12), and year appear in elements 1, 2, and 3 of VALUES, respectively. The year has four significant digits. This intrinsic routine is provided for backwards compatibility with GNU Fortran 77. In new code, programmers should consider the use of the DATE_AND_TIME — Date and time subroutine intrinsic defined by the Fortran 95 standard.
!> Does not return anything.
!> GNU extension
subroutine IDATE(VALUES)
end subroutine

!> IEOR returns the bitwise Boolean exclusive-OR of I and J.
!> The return type is with the kind type parameter of the arguments. A boz-literal-constant is converted to an INTEGER or UNSIGNED with the kind type parameter of the other argument as-if a call to INT — Convert to integer type or UINT – Convert to UNSIGNED type, respectively, occurred.
!> Fortran 90 and later, with boz-literal-constant Fortran 2008 and later, has overloads that are GNU extensions. Extension for UNSIGNED (see Unsigned integers)
intrinsic function IEOR(I, J)
end function

!> Returns the last system error number, as given by the C errno variable.
!> The return value is of type INTEGER and of the default integer kind.
!> GNU extension
intrinsic function IERRNO()
end function

!> Returns the image index belonging to a cosubscript.
!> Scalar default integer with the value of the image index that corresponds to the cosubscripts. For invalid cosubscripts the result is zero.
!> Fortran 2008 and later
intrinsic function IMAGE_INDEX(COARRAY, SUB)
end function

!> Returns the position of the start of the first occurrence of string SUBSTRING as a substring in STRING, counting from one. If SUBSTRING is not present in STRING, zero is returned. If the BACK argument is present and true, the return value is the start of the last occurrence rather than the first.
!> The return value is of type INTEGER and of kind KIND. If KIND is absent, the return value is of default integer kind.
!> Fortran 77 and later, with KIND argument Fortran 2003 and later
intrinsic function INDEX(STRING, SUBSTRING [, BACK [, KIND]])
end function

!> Convert to integer type
!> These functions return a INTEGER variable or array under the following rules: (A) If A is of type INTEGER, INT(A) = A
!> Fortran 77 and later, with boz-literal-constant Fortran 2008 and later.
intrinsic function INT(A [, KIND)
end function

!> Convert to a KIND=2 integer type. This is equivalent to the standard INT intrinsic with an optional argument of KIND=2, and is only included for backwards compatibility.
!> The return value is a INTEGER(2) variable.
!> GNU extension
integer function INT2(A)
end function

!> Convert to a KIND=8 integer type. This is equivalent to the standard INT intrinsic with an optional argument of KIND=8, and is only included for backwards compatibility.
!> The return value is a INTEGER(8) variable.
!> GNU extension
integer function INT8(A)
end function

!> IOR returns the bitwise Boolean inclusive-OR of I and J.
!> The return type is INTEGER with the kind type parameter of the arguments. A boz-literal-constant is converted to an INTEGER or UNSIGNED with the kind type parameter of the other argument as-if a call to INT — Convert to integer type or UINT – Convert to UNSIGNED type, respectively, occurred.
!> Fortran 90 and later, with boz-literal-constant Fortran 2008 and later, has overloads that are GNU extensions. Extension for UNSIGNED (see Unsigned integers)
intrinsic function IOR(I, J)
end function

!> Reduces with bitwise XOR (exclusive or) the elements of ARRAY along dimension DIM if the corresponding element in MASK is TRUE.
!> The result is of the same type as ARRAY. If DIM is absent, a scalar with the bitwise XOR of all elements in ARRAY is returned. Otherwise, an array of rank n-1, where n equals the rank of ARRAY, and a shape similar to that of ARRAY with dimension DIM dropped is returned.
!> Fortran 2008 and later. Extension for UNSIGNED (see Unsigned integers)
intrinsic function IPARITY(ARRAY[, MASK])
end function

!> IRAND(FLAG) returns a pseudo-random number from a uniform distribution between 0 and a system-dependent limit (which is in most cases 2147483647). If FLAG is 0, the next number in the current sequence is returned; if FLAG is 1, the generator is restarted by CALL SRAND(0); if FLAG has any other value, it is used as a new seed with SRAND. This intrinsic routine is provided for backwards compatibility with GNU Fortran 77. It implements a simple modulo generator as provided by g77. For new code, one should consider the use of RANDOM_NUMBER — Pseudo-random number as it implements a superior algorithm.
!> The return value is of INTEGER(kind=4) type.
!> GNU extension
intrinsic function IRAND(I)
end function

!> IS_CONTIGUOUS tests whether an array is contiguous.
!> Returns a LOGICAL of the default kind, which is .TRUE. if ARRAY is contiguous and false otherwise.
!> Fortran 2008 and later
intrinsic function IS_CONTIGUOUS(ARRAY)
end function

!> IS_IOSTAT_END tests whether an variable has the value of the I/O status “end of file”. The function is equivalent to comparing the variable with the IOSTAT_END parameter of the intrinsic module ISO_FORTRAN_ENV.
!> Returns a LOGICAL of the default kind, which is .TRUE. if I has the value that indicates an end of file condition for IOSTAT= specifiers, and is .FALSE. otherwise.
!> Fortran 2003 and later
intrinsic function IS_IOSTAT_END(I)
end function

!> IS_IOSTAT_EOR tests whether an variable has the value of the I/O status “end of record”. The function is equivalent to comparing the variable with the IOSTAT_EOR parameter of the intrinsic module ISO_FORTRAN_ENV.
!> Returns a LOGICAL of the default kind, which is .TRUE. if I has the value that indicates an end of file condition for IOSTAT= specifiers, and is .FALSE. otherwise.
!> Fortran 2003 and later
intrinsic function IS_IOSTAT_EOR(I)
end function

!> Determine whether a unit is connected to a terminal device.
!> Returns .TRUE. if the UNIT is connected to a terminal device, .FALSE. otherwise.
!> GNU extension
intrinsic function ISATTY(UNIT)
end function

!> ISHFT returns a value corresponding to I with all of the bits shifted SHIFT places. A value of SHIFT greater than zero corresponds to a left shift, a value of zero corresponds to no shift, and a value less than zero corresponds to a right shift. If the absolute value of SHIFT is greater than BIT_SIZE(I), the value is undefined. Bits shifted out from the left end or right end are lost; zeros are shifted in from the opposite end.
!> The return value is of type of I.
!> Fortran 90 and later, has overloads that are GNU extensions. Extension for UNSIGNED (see Unsigned integers)
intrinsic function ISHFT(I, SHIFT)
end function

!> ISHFTC returns a value corresponding to I with the rightmost SIZE bits shifted circularly SHIFT places; that is, bits shifted out one end are shifted into the opposite end. A value of SHIFT greater than zero corresponds to a left shift, a value of zero corresponds to no shift, and a value less than zero corresponds to a right shift. The absolute value of SHIFT must be less than SIZE. If the SIZE argument is omitted, it is taken to be equivalent to BIT_SIZE(I).
!> The return value is of the same type as I.
!> Fortran 90 and later, has overloads that are GNU extensions. Extension for UNSIGNED (see Unsigned integers)
intrinsic function ISHFTC(I, SHIFT [, SIZE])
end function

!> ISNAN tests whether a floating-point value is an IEEE Not-a-Number (NaN).
!> Returns a default-kind LOGICAL. The returned value is TRUE if X is a NaN and FALSE otherwise.
!> GNU extension
intrinsic function ISNAN(X)
end function

!> ITIME(VALUES) Fills VALUES with the numerical values at the current local time. The hour (in the range 1-24), minute (in the range 1-60), and seconds (in the range 1-60) appear in elements 1, 2, and 3 of VALUES, respectively. This intrinsic routine is provided for backwards compatibility with GNU Fortran 77. In new code, programmers should consider the use of the DATE_AND_TIME — Date and time subroutine intrinsic defined by the Fortran 95 standard.
!> Does not return anything.
!> GNU extension
subroutine ITIME(VALUES)
end subroutine
