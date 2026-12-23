using Base.Sys

"""
Set the process title. No-op on some operating systems.
"""
set_process_title(title::AbstractString)::Any

"""
Get the process title. On some systems, will always return an empty string.
"""
get_process_title()::Any

"""
Predicate for testing if the OS provides a Unix-like interface. See documentation in Handling Operating System Variation.
"""
isunix([os])::Any

"""
Predicate for testing if the OS is a derivative of Apple Macintosh OS X or Darwin. See documentation in Handling Operating System Variation.
"""
isapple([os])::Any

"""
Predicate for testing if the OS is a derivative of Linux. See documentation in Handling Operating System Variation.
"""
islinux([os])::Any

"""
Predicate for testing if the OS is a derivative of BSD. See documentation in Handling Operating System Variation.
"""
isbsd([os])::Any

"""
Predicate for testing if the OS is a derivative of FreeBSD. See documentation in Handling Operating System Variation.
"""
isfreebsd([os])::Any

"""
Predicate for testing if the OS is a derivative of OpenBSD. See documentation in Handling Operating System Variation.
"""
isopenbsd([os])::Any

"""
Predicate for testing if the OS is a derivative of NetBSD. See documentation in Handling Operating System Variation.
"""
isnetbsd([os])::Any

"""
Predicate for testing if the OS is a derivative of DragonFly BSD. See documentation in Handling Operating System Variation.
"""
isdragonfly([os])::Any

"""
Predicate for testing if the OS is a derivative of Microsoft Windows NT. See documentation in Handling Operating System Variation.
"""
iswindows([os])::Any

"""
Return the version number for the Windows NT Kernel as a VersionNumber, i.e. v"major.minor.build", or v"0.0.0" if this is not running on Windows.
"""
windows_version()::Any

"""
Get the total free memory in RAM in bytes.
"""
free_memory()::Any

"""
Get the total memory in RAM (including that which is currently used) in bytes. This amount may be constrained, e.g., by Linux control groups. For the unconstrained amount, see Sys.total_physical_memory().
"""
total_memory()::Any

"""
Get the free memory of the system in bytes. The entire amount may not be available to the current process; use Sys.free_memory() for the actually available amount.
"""
free_physical_memory()::Any

"""
Get the total memory in RAM (including that which is currently used) in bytes. The entire amount may not be available to the current process; see Sys.total_memory().
"""
total_physical_memory()::Any

"""
Gets the current system uptime in seconds.
"""
uptime()::Any

"""
Return the CPU target string that was used to build the current system image.
"""
sysimage_target()::Any

"""
Predicate for testing if Julia is running in a JavaScript VM (JSVM), including e.g. a WebAssembly JavaScript embedding in a web browser.
"""
isjsvm([os])::Any

"""
Get the load average. See: https://en.wikipedia.org/wiki/Load_(computing).
"""
loadavg()::Any

"""
Return true if the given path has executable permissions.
"""
isexecutable(path::String)::Any

"""
Return false if the specified IO object is not readable.
"""
isreadable(io)::Bool

"""
Return false if the specified IO object is not writable.
"""
iswritable(io)::Bool

"""
Given a program name, search the current PATH to find the first binary with the proper executable permissions that can be run and return an absolute path to it, or return nothing if no such program is available. If a path with a directory in it is passed in for program_name, tests that exact path for executable permissions only (with .exe and .com extensions added on Windows platforms); no searching of PATH is performed.
"""
which(program_name::String)::Any

"""
Return the username for the current user. If the username cannot be determined or is empty, this function throws an error.
"""
username()::String
