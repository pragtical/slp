!> Query dynamic types for equality.
!> The return value is a scalar of type default logical. It is true if and only if the dynamic type of A is the same as the dynamic type of B.
!> Fortran 2003 and later
intrinsic function SAME_TYPE_AS(A, B)
end function

!> SCALE(X,I) returns X * RADIX(X)**I.
!> The return value is of the same type and kind as X. Its value is X * RADIX(X)**I.
!> Fortran 90 and later
intrinsic function SCALE(X, I)
end function

!> Scans a STRING for any of the characters in a SET of characters. If BACK is either absent or equals FALSE, this function returns the position of the leftmost character of STRING that is in SET. If BACK equals TRUE, the rightmost position is returned. If no character of SET is found in STRING, the result is zero.
!> The return value is of type INTEGER and of kind KIND. If KIND is absent, the return value is of default integer kind.
!> Fortran 90 and later, with KIND argument Fortran 2003 and later
intrinsic function SCAN(STRING, SET[, BACK [, KIND]])
end function

!> SECNDS(X) gets the time in seconds from the real-time system clock. X is a reference time, also in seconds. If this is zero, the time in seconds from midnight is returned. This function is non-standard and its use is discouraged.
!> None
!> GNU extension
intrinsic function SECNDS(X)
end function

!> Returns a REAL(4) value representing the elapsed CPU time in seconds. This provides the same functionality as the standard CPU_TIME intrinsic, and is only included for backwards compatibility. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> In either syntax, TIME is set to the process’s current runtime in seconds.
!> GNU extension
subroutine SECOND(TIME)
end subroutine

!> SELECTED_CHAR_KIND(NAME) returns the kind value for the character set named NAME, if a character set with such a name is supported, or -1 otherwise. Currently, supported character sets include “ASCII” and “DEFAULT”, which are equivalent, and “ISO_10646” (Universal Character Set, UCS-4) which is commonly known as Unicode.
!> Fortran 2003 and later
intrinsic function SELECTED_CHAR_KIND(NAME)
end function

!> SELECTED_INT_KIND(R) return the kind value of the smallest integer type that can represent all values ranging from -10^R (exclusive) to 10^R (exclusive). If there is no integer kind that accommodates this range, SELECTED_INT_KIND returns -1.
!> Fortran 90 and later
intrinsic function SELECTED_INT_KIND(R)
end function

!> SELECTED_LOGICAL_KIND(BITS) return the kind value of the smallest logical type whose storage size in bits is at least BITS. If there is no such logical kind, SELECTED_LOGICAL_KIND returns -1.
!> Fortran 2023 and later
intrinsic function SELECTED_LOGICAL_KIND(BITS)
end function

!> SELECTED_REAL_KIND(P,R) returns the kind value of a real data type with decimal precision of at least P digits, exponent range of at least R, and with a radix of RADIX.
!> SELECTED_REAL_KIND returns the value of the kind type parameter of a real data type with decimal precision of at least P digits, a decimal exponent range of at least R, and with the requested RADIX. If the RADIX parameter is absent, real kinds with any radix can be returned. If more than one real data type meet the criteria, the kind of the data type with the smallest decimal precision is returned. If no real data type matches the criteria, the result is -1 if the processor does not support a real data type with a precision greater than or equal to P, but the R and RADIX requirements can be fulfilled
!> Fortran 90 and later, with RADIX Fortran 2008 or later
intrinsic function SELECTED_REAL_KIND([P, R, RADIX])
end function

!> SELECTED_UNSIGNED_KIND(R) return the kind value of the smallest integer type that can represent all values ranging from 0 to 10^R (exclusive). If there is no unsigned kind that accommodates this range, SELECTED_UNSIGNED_KIND returns -1.
!> Extension for UNSIGNED (see Unsigned integers)
intrinsic function SELECTED_UNSIGNED_KIND(R)
end function

!> SET_EXPONENT(X, I) returns the real number whose fractional part is that of X and whose exponent part is I.
!> The return value is of the same type and kind as X. The real number whose fractional part is that of X and whose exponent part if I is returned; it is FRACTION(X) * RADIX(X)**I.
!> Fortran 90 and later
intrinsic function SET_EXPONENT(X, I)
end function

!> Determines the shape of an array.
!> An INTEGER array of rank one with as many elements as SOURCE has dimensions. The elements of the resulting array correspond to the extend of SOURCE along the respective dimensions. If SOURCE is a scalar, the result is the rank one array of size zero. If KIND is absent, the return value has the default integer kind otherwise the specified kind.
!> Fortran 90 and later, with KIND argument Fortran 2003 and later
intrinsic function SHAPE(SOURCE [, KIND])
end function

!> SHIFTA returns a value corresponding to I with all of the bits shifted right by SHIFT places. SHIFT that be nonnegative and less than or equal to BIT_SIZE(I), otherwise the result value is undefined. Bits shifted out from the right end are lost. The fill is arithmetic: the bits shifted in from the left end are equal to the leftmost bit, which in two’s complement representation is the sign bit.
!> The return value is of the same type and kind as I.
!> Fortran 2008 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function SHIFTA(I, SHIFT)
end function

!> SHIFTL returns a value corresponding to I with all of the bits shifted left by SHIFT places. SHIFT shall be nonnegative and less than or equal to BIT_SIZE(I), otherwise the result value is undefined. Bits shifted out from the left end are lost, and bits shifted in from the right end are set to 0.
!> The return value is of the same type and kind as I.
!> Fortran 2008 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function SHIFTL(I, SHIFT)
end function

!> SHIFTR returns a value corresponding to I with all of the bits shifted right by SHIFT places. SHIFT shall be nonnegative and less than or equal to BIT_SIZE(I), otherwise the result value is undefined. Bits shifted out from the right end are lost, and bits shifted in from the left end are set to 0.
!> The return value is of type INTEGER and of the same kind as I.
!> Fortran 2008 and later
intrinsic function SHIFTR(I, SHIFT)
end function

!> SIGN(A,B) returns the value of A with the sign of B.
!> The kind of the return value is that of A and B. If B \ge 0 then the result is ABS(A), else it is -ABS(A).
!> Fortran 77 and later
intrinsic function SIGN(A, B)
end function

!> SIGNAL(NUMBER, HANDLER [, STATUS]) causes external subroutine HANDLER to be executed with a single integer argument passed by value when signal NUMBER occurs. If HANDLER is an integer, it can be used to turn off handling of signal NUMBER or revert to its default action. See signal(2). If SIGNAL is called as a subroutine and the STATUS argument is supplied, it is set to the value returned by signal(2).
!> The SIGNAL function returns the value returned by signal(2).
!> GNU extension
subroutine SIGNAL(NUMBER, HANDLER [, STATUS])
end subroutine

!> SIN(X) computes the sine of X.
!> The return value has same type and kind as X.
!> Fortran 77 and later
intrinsic function SIN(X)
end function

!> SIND(X) computes the sine of X in degrees.
!> The return value has same type and kind as X, and its value is in degrees.
!> Fortran 2023
intrinsic function SIND(X)
end function

!> SINH(X) computes the hyperbolic sine of X.
!> The return value has same type and kind as X.
!> Fortran 90 and later, for a complex argument Fortran 2008 or later, has a GNU extension
intrinsic function SINH(X)
end function

!> SINPI(X) computes \sin(\pi x) without performing an explicit multiplication by \pi. This is achieved through argument reduction where |x| = n + r with n an integer and 0 \leq r \le 1. Due to the properties of floating-point arithmetic, the useful range for X is defined by ABS(X) <= REAL(2,KIND(X))**DIGITS(X).
!> The return value is of the same type and kind as X. The result is in half-revolutions and satisfies -1 \leq \sinpi (x) \leq 1.
!> Fortran 2023
intrinsic function SINPI(X)
end function

!> Determine the extent of ARRAY along a specified dimension DIM, or the total number of elements in ARRAY if DIM is absent.
!> The return value is of type INTEGER and of kind KIND. If KIND is absent, the return value is of default integer kind.
!> Fortran 90 and later, with KIND argument Fortran 2003 and later
intrinsic function SIZE(ARRAY[, DIM [, KIND]])
end function

!> SIZEOF(X) calculates the number of bytes of storage the expression X occupies.
!> The return value is of type integer and of the system-dependent kind C_SIZE_T (from the ISO_C_BINDING module). Its value is the number of bytes occupied by the argument. If the argument has the POINTER attribute, the number of bytes of the storage area pointed to is returned. If the argument is of a derived type with POINTER or ALLOCATABLE components, the return value does not account for the sizes of the data pointed to by these components. If the argument is polymorphic, the size according to the dynamic type is returned. The argument may not be a procedure or procedure pointer. Note that the code assumes for arrays that those are contiguous; for contiguous arrays, it returns the storage or an array element multiplied by the size of the array.
!> GNU extension
intrinsic function SIZEOF(X)
end function

!> Calling this subroutine causes the process to pause for SECONDS seconds.
!> GNU extension
subroutine SLEEP(SECONDS)
end subroutine

!> Determines the distance between the argument X and the nearest adjacent number of the same type.
!> The result is of the same type as the input argument X.
!> Fortran 90 and later
intrinsic function SPACING(X)
end function

!> Updates the integer POS to the position of the next (or previous) separator in STRING. If BACK is absent or is present with the value false, POS is assigned the position of the leftmost token delimiter in STRING whose position is greater than POS, or if there is no such character, it is assigned a value one greater than the length of STRING. This identifies a token with starting position one greater than the value of POS on invocation, and ending position one less than the value of POS on return. If BACK is present with the value true, POS is assigned the position of the rightmost token delimiter in STRING whose position is less than POS, or if there is no such character, it is assigned the value zero. This identifies a token with ending position one less than the value of POS on invocation, and starting position one greater than the value of POS on return.
!> Fortran 2023
subroutine SPLIT(STRING, SET, POS [, BACK])
end subroutine

!> Replicates a SOURCE array NCOPIES times along a specified dimension DIM.
!> The result is an array of the same type as SOURCE and has rank n+1 where n equals the rank of SOURCE.
!> Fortran 90 and later
intrinsic function SPREAD(SOURCE, DIM, NCOPIES)
end function

!> SQRT(X) computes the square root of X.
!> The return value is of type REAL or COMPLEX. The kind type parameter is the same as X.
!> Fortran 77 and later
intrinsic function SQRT(X)
end function

!> SRAND reinitializes the pseudo-random number generator called by RAND and IRAND. The new seed used by the generator is specified by the required argument SEED.
!> Does not return anything.
!> GNU extension
subroutine SRAND(SEED)
end subroutine

!> This function returns information about a file. No permissions are required on the file itself, but execute (search) permission is required on all of the directories in path that lead to the file. The elements that are obtained and stored in the array VALUES: VALUES(1) Device ID VALUES(2) Inode number VALUES(3) File mode VALUES(4) Number of links VALUES(5) Owner’s uid VALUES(6) Owner’s gid VALUES(7) ID of device containing directory entry for file (0 if not available) VALUES(8) File size (bytes) VALUES(9) Last access time VALUES(10) Last modification time VALUES(11) Last file status change time VALUES(12) Preferred I/O block size (-1 if not available) VALUES(13) Number of blocks allocated (-1 if not available) Not all these elements are relevant on all systems. If an element is not relevant, it is returned as 0. If the value of an element would overflow the range of default integer, a -1 is returned instead. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> GNU extension
subroutine STAT(NAME, VALUES [, STATUS])
end subroutine

!> Returns the storage size of argument A in bits.
!> Fortran 2008 and later
intrinsic function STORAGE_SIZE(A [, KIND])
end function

!> Adds the elements of ARRAY along dimension DIM if the corresponding element in MASK is TRUE.
!> The result is of the same type as ARRAY. If DIM is absent, a scalar with the sum of all elements in ARRAY is returned. Otherwise, an array of rank n-1, where n equals the rank of ARRAY, and a shape similar to that of ARRAY with dimension DIM dropped is returned.
!> Fortran 90 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function SUM(ARRAY[, MASK])
end function

!> Makes a symbolic link from file PATH1 to PATH2. A null character (CHAR(0)) can be used to mark the end of the names in PATH1 and PATH2; otherwise, trailing blanks in the file names are ignored. If the STATUS argument is supplied, it contains 0 on success or a nonzero error code upon return; see symlink(2). If the system does not supply symlink(2), ENOSYS is returned. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> GNU extension
subroutine SYMLNK(PATH1, PATH2 [, STATUS])
end subroutine

!> Passes the command COMMAND to a shell (see system(3)). If argument STATUS is present, it contains the value returned by system(3), which is presumably 0 if the shell command succeeded. Note that which shell is used to invoke the command is system-dependent and environment-dependent. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit. Note that the system function need not be thread-safe. It is the responsibility of the user to ensure that system is not called concurrently.
!> GNU extension
subroutine SYSTEM(COMMAND [, STATUS])
end subroutine

!> Determines the COUNT of a processor clock since an unspecified time in the past modulo COUNT_MAX, COUNT_RATE determines the number of clock ticks per second. If the platform supports a monotonic clock, that clock is used and can, depending on the platform clock implementation, provide up to nanosecond resolution. If a monotonic clock is not available, the implementation falls back to a realtime clock. COUNT_RATE is system dependent and can vary depending on the kind of the arguments. For kind=4 arguments (and smaller integer kinds), COUNT represents milliseconds, while for kind=8 arguments (and larger integer kinds), COUNT typically represents micro- or nanoseconds depending on resolution of the underlying platform clock. COUNT_MAX usually equals HUGE(COUNT_MAX). Note that the millisecond resolution of the kind=4 version implies that the COUNT wraps around in roughly 25 days. In order to avoid issues with the wrap-around and for more precise timing, please use the kind=8 version. If there is no clock, or querying the clock fails, COUNT is set to -HUGE(COUNT), and COUNT_RATE and COUNT_MAX are set to zero. When running on a platform using the GNU C library (glibc) version 2.16 or older, or a derivative thereof, the high resolution monotonic clock is available only when linking with the rt library. This can be done explicitly by adding the -lrt flag when linking the application, but is also done implicitly when using OpenMP. On the Windows platform, the version with kind=4 arguments uses the GetTickCount function, whereas the kind=8 version uses QueryPerformanceCounter and QueryPerformanceCounterFrequency. For more information, and potential caveats, please see the platform documentation.
!> Fortran 90 and later
subroutine SYSTEM_CLOCK([COUNT, COUNT_RATE, COUNT_MAX])
end subroutine
