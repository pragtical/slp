using FileWatching.Pidfile

"""
Create a pidfile lock for the path "at" for the current process or the process identified by pid or proc. Can take a function to execute once locked, for usage in do blocks, after which the lock will be automatically closed. If the lock fails and wait is false, then an error is thrown.
"""
mkpidlock([f::Function], at::String, [pid::Cint]; kwopts...)::Any

"""
Create a pidfile lock for the path "at" for the current process or the process identified by pid or proc. Can take a function to execute once locked, for usage in do blocks, after which the lock will be automatically closed. If the lock fails and wait is false, then an error is thrown.
"""
mkpidlock(at::String, proc::Process; kwopts...)::Any

"""
Like mkpidlock except returns false instead of waiting if the file is already locked.
"""
trymkpidlock([f::Function], at::String, [pid::Cint]; kwopts...)::Any

"""
Like mkpidlock except returns false instead of waiting if the file is already locked.
"""
trymkpidlock(at::String, proc::Process; kwopts...)::Any

"""
Create a new a file for read-write advisory-exclusive access. If wait is false then error out if the lock files exist otherwise block until we get the lock.
"""
open_exclusive(path::String; mode, poll_interval, wait, stale_age, refresh)::Any

"""
Try to create a new file for read-write advisory-exclusive access, return nothing if it already exists.
"""
tryopen_exclusive(path::String, mode::Integer = 0o444)::Any

"""
Write our pidfile format to an open IO descriptor.
"""
write_pidfile(io, pid)::Any

"""
Attempt to parse our pidfile format, replaced an element with (0, "", 0.0), respectively, for any read that failed.
"""
parse_pidfile(file::Union{IO, String})::Any

"""
Helper function for open_exclusive for deciding if a pidfile is stale.
"""
stale_pidfile(path::String, stale_age::Real, refresh::Real)::Any

"""
Attempt to conservatively estimate whether pid is a valid process id.
"""
isvalidpid(hostname::String, pid::Cuint)::Any
