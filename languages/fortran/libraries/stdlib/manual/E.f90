!> EOSHIFT(ARRAY, SHIFT[, BOUNDARY, DIM]) performs an end-off shift on elements of ARRAY along the dimension of DIM. If DIM is omitted it is taken to be 1. DIM is a scalar of type INTEGER in the range of 1 \leq DIM \leq n) where n is the rank of ARRAY. If the rank of ARRAY is one, then all elements of ARRAY are shifted by SHIFT places. If rank is greater than one, then all complete rank one sections of ARRAY along the given dimension are shifted. Elements shifted out one end of each rank one section are dropped. If BOUNDARY is present then the corresponding value of from BOUNDARY is copied back in the other end. If BOUNDARY is not present then the following are copied in depending on the type of ARRAY. Array Type Boundary Value Numeric 0 of the type and kind of ARRAY. Logical .FALSE.. Character(len) len blanks.
!> Returns an array of same type and rank as the ARRAY argument.
!> Fortran 90 and later, extension for UNSIGNED (see Unsigned integers)
intrinsic function EOSHIFT(ARRAY, SHIFT [, BOUNDARY, DIM])
end function

!> EPSILON(X) returns the smallest number E of the same kind as X such that 1 + E > 1.
!> The return value is of same type as the argument.
!> Fortran 90 and later
intrinsic function EPSILON(X)
end function

!> ERF(X) computes the error function of X.
!> The return value is of type REAL, of the same kind as X and lies in the range -1 \leq erf (x) \leq 1 .
!> Fortran 2008 and later
intrinsic function ERF(X)
end function

!> ERFC(X) computes the complementary error function of X.
!> The return value is of type REAL and of the same kind as X. It lies in the range 0 \leq erfc (x) \leq 2 .
!> Fortran 2008 and later
intrinsic function ERFC(X)
end function

!> ERFC_SCALED(X) computes the exponentially-scaled complementary error function of X.
!> The return value is of type REAL and of the same kind as X.
!> Fortran 2008 and later
intrinsic function ERFC_SCALED(X)
end function

!> ETIME(VALUES, TIME) returns the number of seconds of runtime since the start of the process’s execution in TIME. VALUES returns the user and system components of this time in VALUES(1) and VALUES(2) respectively. TIME is equal to VALUES(1) + VALUES(2). On some systems, the underlying timings are represented using types with sufficiently small limits that overflows (wrap around) are possible, such as 32-bit types. Therefore, the values returned by this intrinsic might be, or become, negative, or numerically less than previous values, during a single run of the compiled program. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit. VALUES and TIME are INTENT(OUT) and provide the following: VALUES(1): User time in seconds. VALUES(2): System time in seconds. TIME: Run time since start in seconds.
!> Elapsed time in seconds since the start of program execution.
!> GNU extension
subroutine ETIME(VALUES, TIME)
end subroutine

!> EVENT_QUERY assigns the number of events to COUNT that have been posted to the EVENT variable and not yet been removed by calling EVENT WAIT. When STAT is present and the invocation is successful, it is assigned the value 0. If it is present and the invocation fails, it is assigned a positive value and COUNT is assigned the value -1.
!> TS 18508 or later
subroutine EVENT_QUERY(EVENT, COUNT [, STAT])
end subroutine

!> EXECUTE_COMMAND_LINE runs a shell command, synchronously or asynchronously. The COMMAND argument is passed to the shell and executed (The shell is sh on Unix systems, and cmd.exe on Windows.). If WAIT is present and has the value false, the execution of the command is asynchronous if the system supports it; otherwise, the command is executed synchronously using the C library’s system call. The three last arguments allow the user to get status information. After synchronous execution, EXITSTAT contains the integer exit code of the command, as returned by system. CMDSTAT is set to zero if the command line was executed (whatever its exit status was). CMDMSG is assigned an error message if an error has occurred. Note that the system function need not be thread-safe. It is the responsibility of the user to ensure that system is not called concurrently. For asynchronous execution on supported targets, the POSIX posix_spawn or fork functions are used. Also, a signal handler for the SIGCHLD signal is installed.
!> Fortran 2008 and later
subroutine EXECUTE_COMMAND_LINE(COMMAND [, WAIT, EXITSTAT, CMDSTAT, CMDMSG ])
end subroutine

!> EXIT causes immediate termination of the program with status. If status is omitted it returns the canonical success for the system. All Fortran I/O units are closed.
!> STATUS is passed to the parent process on exit.
!> GNU extension
subroutine EXIT([STATUS])
end subroutine

!> EXP(X) computes the base e exponential of X.
!> The return value has same type and kind as X.
!> Fortran 77 and later, has overloads that are GNU extensions
intrinsic function EXP(X)
end function

!> EXPONENT(X) returns the value of the exponent part of X. If X is zero the value returned is zero.
!> The return value is of type default INTEGER.
!> Fortran 90 and later
intrinsic function EXPONENT(X)
end function

!> Query dynamic type for extension.
!> The return value is a scalar of type default logical. It is true if and only if the dynamic type of A is an extension type of the dynamic type of MOLD.
!> Fortran 2003 and later
intrinsic function EXTENDS_TYPE_OF(A, MOLD)
end function
