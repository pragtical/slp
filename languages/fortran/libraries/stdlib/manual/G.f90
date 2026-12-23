!> GAMMA(X) computes Gamma (\Gamma) of X. For positive, integer values of X the Gamma function simplifies to the factorial function \Gamma(x)=(x-1)!.
!> The return value is of type REAL of the same kind as X.
!> Fortran 2008 and later
intrinsic function GAMMA(X)
end function

!> Returns the system error message corresponding to the last system error. This resembles the functionality of strerror(3) in C.
!> GNU extension
subroutine GERROR(RESULT)
end subroutine

!> Retrieve the POS-th argument that was passed on the command line when the containing program was invoked. This intrinsic routine is provided for backwards compatibility with GNU Fortran 77. In new code, programmers should consider the use of the GET_COMMAND_ARGUMENT — Get command line arguments intrinsic defined by the Fortran 2003 standard.
!> After GETARG returns, the VALUE argument holds the POSth command line argument. If VALUE cannot hold the argument, it is truncated to fit the length of VALUE. If there are less than POS arguments specified at the command line, VALUE is filled with blanks. If POS = 0, VALUE is set to the name of the program (on systems that support this feature).
!> GNU extension
subroutine GETARG(POS, VALUE)
end subroutine

!> Retrieve the entire command line that was used to invoke the program.
!> If COMMAND is present, stores the entire command line that was used to invoke the program in COMMAND. If LENGTH is present, it is assigned the length of the command line. If STATUS is present, it is assigned 0 upon success of the command, -1 if COMMAND is too short to store the command line, or a positive value in case of an error.
!> Fortran 2003 and later
subroutine GET_COMMAND([COMMAND, LENGTH, STATUS])
end subroutine

!> Retrieve the NUMBER-th argument that was passed on the command line when the containing program was invoked.
!> After GET_COMMAND_ARGUMENT returns, the VALUE argument holds the NUMBER-th command line argument. If VALUE cannot hold the argument, it is truncated to fit the length of VALUE. If there are less than NUMBER arguments specified at the command line, VALUE is filled with blanks. If NUMBER = 0, VALUE is set to the name of the program (on systems that support this feature). The LENGTH argument contains the length of the NUMBER-th command line argument. If the argument retrieval fails, STATUS is a positive number; if VALUE contains a truncated command line argument, STATUS is -1; and otherwise the STATUS is zero.
!> Fortran 2003 and later
subroutine GET_COMMAND_ARGUMENT(NUMBER [, VALUE, LENGTH, STATUS])
end subroutine

!> Get current working directory. This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> GNU extension
subroutine GETCWD(C [, STATUS])
end subroutine

!> Get the VALUE of the environmental variable NAME. This intrinsic routine is provided for backwards compatibility with GNU Fortran 77. In new code, programmers should consider the use of the GET_ENVIRONMENT_VARIABLE — Get an environmental variable intrinsic defined by the Fortran 2003 standard. Note that GETENV need not be thread-safe. It is the responsibility of the user to ensure that the environment is not being updated concurrently with a call to the GETENV intrinsic.
!> Stores the value of NAME in VALUE. If VALUE is not large enough to hold the data, it is truncated. If NAME is not set, VALUE is filled with blanks.
!> GNU extension
subroutine GETENV(NAME, VALUE)
end subroutine

!> Get the VALUE of the environmental variable NAME. Note that GET_ENVIRONMENT_VARIABLE need not be thread-safe. It is the responsibility of the user to ensure that the environment is not being updated concurrently with a call to the GET_ENVIRONMENT_VARIABLE intrinsic.
!> Stores the value of NAME in VALUE. If VALUE is not large enough to hold the data, it is truncated. If NAME is not set, VALUE is filled with blanks. Argument LENGTH contains the length needed for storing the environment variable NAME or zero if it is not present. STATUS is -1 if VALUE is present but too short for the environment variable; it is 1 if the environment variable does not exist and 2 if the processor does not support environment variables; in all other cases STATUS is zero. If TRIM_NAME is present with the value .FALSE., the trailing blanks in NAME are significant; otherwise they are not part of the environment variable name.
!> Fortran 2003 and later
subroutine GET_ENVIRONMENT_VARIABLE(NAME[, VALUE, LENGTH, STATUS, TRIM_NAME)
end subroutine

!> Returns the numerical group ID of the current process.
!> The return value of GETGID is an INTEGER of the default kind.
!> GNU extension
intrinsic function GETGID()
end function

!> Gets the username under which the program is running.
!> Stores the current user name in C. (On systems where POSIX functions geteuid and getpwuid are not available, and the getlogin function is not implemented either, this returns a blank string.)
!> GNU extension
subroutine GETLOG(C)
end subroutine

!> Returns the numerical process identifier of the current process.
!> The return value of GETPID is an INTEGER of the default kind.
!> GNU extension
intrinsic function GETPID()
end function

!> Returns the handle of the current team, if LEVEL is not given. Or the team specified by LEVEL, where LEVEL is one of the constants INITIAL_TEAM, PARENT_TEAM or CURRENT_TEAM from the intrinsic module ISO_FORTRAN_ENV. Calling the function with PARENT_TEAM while being on the initial team, returns a handle to the initial team. This ensures that always a valid team is returned, given that team handles can neither be checked for validity nor compared with each other or null.
!> An opaque handle of TEAM_TYPE from the intrinsic module ISO_FORTRAN_ENV.
!> Fortran 2018 or later
intrinsic function GET_TEAM([LEVEL])
end function

!> Returns the numerical user ID of the current process.
!> The return value of GETUID is an INTEGER of the default kind.
!> GNU extension
intrinsic function GETUID()
end function

!> Given a system time value TIME (as provided by the TIME — Time function intrinsic), fills VALUES with values extracted from it appropriate to the UTC time zone (Universal Coordinated Time, also known in some countries as GMT, Greenwich Mean Time), using gmtime(3). This intrinsic routine is provided for backwards compatibility with GNU Fortran 77. In new code, programmers should consider the use of the DATE_AND_TIME — Date and time subroutine intrinsic defined by the Fortran 95 standard.
!> The elements of VALUES are assigned as follows: Seconds after the minute, range 0–59 or 0–61 to allow for leap seconds Minutes after the hour, range 0–59 Hours past midnight, range 0–23 Day of month, range 1–31 Number of months since January, range 0–11 Years since 1900 Number of days since Sunday, range 0–6 Days since January 1, range 0–365 Daylight savings indicator: positive if daylight savings is in effect, zero if not, and negative if the information is not available.
!> GNU extension
subroutine GMTIME(TIME, VALUES)
end subroutine
