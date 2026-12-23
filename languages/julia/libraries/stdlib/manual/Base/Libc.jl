using Base.Libc

"""
Get the local machine's host name.
"""
gethostname()::String

"""
Get Julia's process ID.
"""
getpid()::Int32

"""
Get the system time in seconds since the epoch, with fairly high (typically, microsecond) resolution.
"""
time()::Float64

"""
Call malloc from the C standard library.
"""
malloc(size::Integer)::Ptr{Cvoid}

"""
Call calloc from the C standard library.
"""
calloc(num::Integer, size::Integer)::Ptr{Cvoid}

"""
Call realloc from the C standard library.
"""
realloc(addr::Ptr, size::Integer)::Ptr{Cvoid}

"""
Call free from the C standard library. Only use this on memory obtained from malloc, not on pointers retrieved from other C libraries. Ptr objects obtained from C libraries should be freed by the free functions defined in that library, to avoid assertion failures if multiple libc libraries exist on the system.
"""
free(addr::Ptr)::Any

"""
Get the value of the C library's errno. If an argument is specified, it is used to set the value of errno.
"""
errno([code])::Any

"""
Convert a system call error code to a descriptive string
"""
strerror(n=errno())::Any

"""
Call the Win32 GetLastError function [only available on Windows].
"""
GetLastError()::Any

"""
Convert a Win32 system call error code to a descriptive string [only available on Windows].
"""
FormatMessage(n=GetLastError())::Any

"""
Converts a TmStruct struct to a number of seconds since the epoch.
"""
time(t::TmStruct)::Float64

"""
Convert time, given as a number of seconds since the epoch or a TmStruct, to a formatted string using the given format. Supported formats are the same as those in the standard C library.
"""
strftime([format], time)::Any

"""
Parse a formatted time string into a TmStruct giving the seconds, minute, hour, date, etc. Supported formats are the same as those in the standard C library. On some platforms, timezones will not be parsed correctly. If the result of this function will be passed to time to convert it to seconds since the epoch, the isdst field should be filled in manually. Setting it to -1 will tell the C library to use the current system settings to determine the timezone.
"""
strptime([format], timestr)::Any

"""
Convert a number of seconds since the epoch to broken-down format, with fields sec, min, hour, mday, month, year, wday, yday, and isdst.
"""
TmStruct([seconds])::Any

"""
A libc FILE*, representing an opened file.
"""
FILE(::Ptr)::Any

"""
A libc FILE*, representing an opened file.
"""
FILE(::IO)::Any

"""
Duplicate the file descriptor src so that the duplicate refers to the same OS resource (e.g. a file or socket). A target file descriptor may optionally be passed to use for the new duplicate.
"""
dup(src::RawFD[, target::RawFD])::RawFD

"""
Flushes the C stdout and stderr streams (which may have been written to by external C code).
"""
flush_cstdio()::Any

"""
Suspends execution for s seconds. This function does not yield to Julia's scheduler and therefore blocks the Julia thread that it is running on for the duration of the sleep time.
"""
systemsleep(s::Real)::Any

"""
Make a FIFO special file (a named pipe) at path. Return path as-is on success.
"""
mkfifo(path::AbstractString, [mode::Integer])::path
