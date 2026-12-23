using FileWatching

"""
Monitor a file descriptor fd for changes in the read or write availability, and with a timeout given by timeout_s seconds.
"""
poll_fd(fd, timeout_s::Real=-1; readable=false, writable=false)::Any

"""
Monitor a file for changes by polling every interval_s seconds until a change occurs or timeout_s seconds have elapsed. The interval_s should be a long period; the default is 5.007 seconds.
"""
poll_file(path::AbstractString, interval_s::Real=5.007, timeout_s::Real=-1)::(previous::StatStruct, current)

"""
Watch file or directory path for changes until a change occurs or timeout_s seconds have elapsed. This function does not poll the file system and instead uses platform-specific functionality to receive notifications from the operating system (e.g. via inotify on Linux). See the NodeJS documentation linked below for details.
"""
watch_file(path::AbstractString, timeout_s::Real=-1)::Any

"""
Watch a file or directory path for changes until a change has occurred or timeout_s seconds have elapsed. This function does not poll the file system and instead uses platform-specific functionality to receive notifications from the operating system (e.g. via inotify on Linux). See the NodeJS documentation linked below for details.
"""
watch_folder(path::AbstractString, timeout_s::Real=-1)::Any

"""
Stop background tracking of changes for path. It is not recommended to do this while another task is waiting for watch_folder to return on the same path, as the result may be unpredictable.
"""
unwatch_folder(path::AbstractString)::Any

"""
Watch file or directory path (which must exist) for changes until a change occurs. This function does not poll the file system and instead uses platform-specific functionality to receive notifications from the operating system (e.g. via inotify on Linux). See the NodeJS documentation linked below for details.
"""
FileMonitor(path::AbstractString)::Any

"""
Watch a file or directory path for changes until a change has occurred. This function does not poll the file system and instead uses platform-specific functionality to receive notifications from the operating system (e.g. via inotify on Linux). See the NodeJS documentation linked below for details.
"""
FolderMonitor(folder::AbstractString)::Any

"""
Monitor a file for changes by polling stat every interval_s seconds until a change occurs or timeout_s seconds have elapsed. The interval_s should be a long period; the default is 5.007 seconds. Call stat on it to get the most recent, but old, result.
"""
PollingFileWatcher(path::AbstractString, interval_s::Real=5.007)::Any

"""
Monitor a file descriptor fd for changes in the read or write availability.
"""
FDWatcher(fd::Union{RawFD,WindowsRawSocket}, readable::Bool, writable::Bool)::Any
