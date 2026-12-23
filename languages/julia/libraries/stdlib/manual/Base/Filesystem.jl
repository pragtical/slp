using Base.Filesystem

"""
Get the current working directory.
"""
pwd()::String

"""
Set the current working directory.
"""
cd(dir::AbstractString=homedir())::Any

"""
Temporarily change the current working directory to dir, apply function f and finally return to the original directory.
"""
cd(f::Function, dir::AbstractString=homedir())::Any

"""
Return the names in the directory dir or the current working directory if not given. When join is false, readdir returns just the names in the directory as is; when join is true, it returns joinpath(dir, name) for each name so that the returned strings are full paths. If you want to get absolute paths back, call readdir with an absolute directory path and join set to true.
"""
readdir(dir::AbstractString=pwd(); join::Bool = false, sort::Bool = true, )::Vector{String}

"""
Return an iterator that walks the directory tree of a directory.
"""
walkdir(dir = pwd(); topdown=true, follow_symlinks=false, onerror=throw)::Any

"""
Make a new directory with name path and permissions mode. mode defaults to 0o777, modified by the current file creation mask. This function never creates more than one directory. If the directory already exists, or some intermediate directories do not exist, this function throws an error. See mkpath for a function which creates all required intermediate directories. Return path.
"""
mkdir(path::AbstractString; mode::Unsigned = 0o777)::Any

"""
Create all intermediate directories in the path as required. Directories are created with the permissions mode which defaults to 0o777 and is modified by the current file creation mask. Unlike mkdir, mkpath does not error if path (or parts of it) already exists. However, an error will be thrown if path (or parts of it) points to an existing file. Return path.
"""
mkpath(path::AbstractString; mode::Unsigned = 0o777)::Any

"""
Creates a hard link to an existing source file src with the name dst. The destination, dst, must not exist.
"""
hardlink(src::AbstractString, dst::AbstractString)::Any

"""
Creates a symbolic link to target with the name link.
"""
symlink(target::AbstractString, link::AbstractString; dir_target = false)::Any

"""
Return the target location a symbolic link path points to.
"""
readlink(path::AbstractString)::String

"""
Change the permissions mode of path to mode. Only integer modes (e.g. 0o777) are currently supported. If recursive=true and the path is a directory all permissions in that directory will be recursively changed. Return path.
"""
chmod(path::AbstractString, mode::Integer; recursive::Bool=false)::Any

"""
Change the owner and/or group of path to owner and/or group. If the value entered for owner or group is -1 the corresponding ID will not change. Only integer owners and groups are currently supported. Return path.
"""
chown(path::AbstractString, owner::Integer, group::Integer=-1)::Any

"""
Returns statistics in bytes about the disk that contains the file or directory pointed at by path. If no argument is passed, statistics about the disk that contains the current working directory are returned.
"""
diskstat(path=pwd())::Any

"""
Like stat, but for symbolic links gets the info for the link itself rather than the file it refers to.
"""
lstat(path)::Any

"""
Like stat, but for symbolic links gets the info for the link itself rather than the file it refers to.
"""
lstat(path_elements...)::Any

"""
Return the unix timestamp of when the metadata of the file at path was last modified, or the last modified metadata timestamp indicated by the file descriptor stat_struct.
"""
ctime(path)::Any

"""
Return the unix timestamp of when the metadata of the file at path was last modified, or the last modified metadata timestamp indicated by the file descriptor stat_struct.
"""
ctime(path_elements...)::Any

"""
Return the unix timestamp of when the metadata of the file at path was last modified, or the last modified metadata timestamp indicated by the file descriptor stat_struct.
"""
ctime(stat_struct)::Any

"""
Return the unix timestamp of when the file at path was last modified, or the last modified timestamp indicated by the file descriptor stat_struct.
"""
mtime(path)::Any

"""
Return the unix timestamp of when the file at path was last modified, or the last modified timestamp indicated by the file descriptor stat_struct.
"""
mtime(path_elements...)::Any

"""
Return the unix timestamp of when the file at path was last modified, or the last modified timestamp indicated by the file descriptor stat_struct.
"""
mtime(stat_struct)::Any

"""
Return the mode of the file located at path, or the mode indicated by the file descriptor stat_struct.
"""
filemode(path)::Any

"""
Return the mode of the file located at path, or the mode indicated by the file descriptor stat_struct.
"""
filemode(path_elements...)::Any

"""
Return the mode of the file located at path, or the mode indicated by the file descriptor stat_struct.
"""
filemode(stat_struct)::Any

"""
Return a bitfield of the owner permissions for the file at path or file descriptor stat_struct.
"""
uperm(path)::Any

"""
Return a bitfield of the owner permissions for the file at path or file descriptor stat_struct.
"""
uperm(path_elements...)::Any

"""
Return a bitfield of the owner permissions for the file at path or file descriptor stat_struct.
"""
uperm(stat_struct)::Any

"""
Like uperm but gets the permissions of the group owning the file.
"""
gperm(path)::Any

"""
Like uperm but gets the permissions of the group owning the file.
"""
gperm(path_elements...)::Any

"""
Like uperm but gets the permissions of the group owning the file.
"""
gperm(stat_struct)::Any

"""
Like uperm but gets the permissions for people who neither own the file nor are a member of the group owning the file.
"""
operm(path)::Any

"""
Like uperm but gets the permissions for people who neither own the file nor are a member of the group owning the file.
"""
operm(path_elements...)::Any

"""
Like uperm but gets the permissions for people who neither own the file nor are a member of the group owning the file.
"""
operm(stat_struct)::Any

"""
Copy the file, link, or directory from src to dst. force=true will first remove an existing dst.
"""
cp(src::AbstractString, dst::AbstractString; force::Bool=false, follow_symlinks::Bool=false)::Any

"""
Move the file, link, or directory from src to dst. force=true will first remove an existing dst. Return dst.
"""
mv(src::AbstractString, dst::AbstractString; force::Bool=false)::Any

"""
Change the name of a file or directory from oldpath to newpath. If newpath is an existing file or empty directory it may be replaced. Equivalent to rename(2) on Unix. If a path contains a "\0" throw an ArgumentError. On other failures throw an IOError. Return newpath.
"""
rename(oldpath::AbstractString, newpath::AbstractString)::Any

"""
Delete the file, link, or empty directory at the given path. If force=true is passed, a non-existing path is not treated as error. If recursive=true is passed and the path is a directory, then all contents are removed recursively.
"""
rm(path::AbstractString; force::Bool=false, recursive::Bool=false)::Any

"""
Update the mtime on the lock, to indicate it is still fresh.
"""
touch(::Pidfile.LockMonitor)::Any

"""
Generate a temporary file path. This function only returns a path; no file is created. The path is likely to be unique, but this cannot be guaranteed due to the very remote possibility of two simultaneous calls to tempname generating the same file name. The name is guaranteed to differ from all files already existing at the time of the call to tempname.
"""
tempname(parent=tempdir(); cleanup=true, suffix="")::String

"""
Gets the path of the temporary directory. On Windows, tempdir() uses the first environment variable found in the ordered list TMP, TEMP, USERPROFILE. On all other operating systems, tempdir() uses the first environment variable found in the ordered list TMPDIR, TMP, TEMP, and TEMPDIR. If none of these are found, the path "/tmp" is used.
"""
tempdir()::Any

"""
Return (path, io), where path is the path of a new temporary file in parent and io is an open file object for this path. The cleanup option controls whether the temporary file is automatically deleted when the process exits.
"""
mktemp(parent=tempdir(); cleanup=true)::(path, io)

"""
Apply the function f to the result of mktemp(parent) and remove the temporary file upon completion.
"""
mktemp(f::Function, parent=tempdir())::Any

"""
Create a temporary directory in the parent directory with a name constructed from the given prefix and a random suffix, and return its path. Additionally, on some platforms, any trailing 'X' characters in prefix may be replaced with random characters. If parent does not exist, throw an error. The cleanup option controls whether the temporary directory is automatically deleted when the process exits.
"""
mktempdir(parent=tempdir(); prefix="jl_", cleanup=true)::path

"""
Apply the function f to the result of mktempdir(parent; prefix) and remove the temporary directory and all of its contents upon completion.
"""
mktempdir(f::Function, parent=tempdir(); prefix="jl_")::Any

"""
Return true if the path path or file descriptor stat_struct refer to a block device, false otherwise.
"""
isblockdev(path)::Bool

"""
Return true if the path path or file descriptor stat_struct refer to a block device, false otherwise.
"""
isblockdev(path_elements...)::Bool

"""
Return true if the path path or file descriptor stat_struct refer to a block device, false otherwise.
"""
isblockdev(stat_struct)::Bool

"""
Return true if the path path or file descriptor stat_struct refer to a character device, false otherwise.
"""
ischardev(path)::Bool

"""
Return true if the path path or file descriptor stat_struct refer to a character device, false otherwise.
"""
ischardev(path_elements...)::Bool

"""
Return true if the path path or file descriptor stat_struct refer to a character device, false otherwise.
"""
ischardev(stat_struct)::Bool

"""
Return true if path points to a directory, false otherwise.
"""
isdir(path)::Bool

"""
Return true if path points to a directory, false otherwise.
"""
isdir(path_elements...)::Bool

"""
Return true if the file at path or file descriptor stat_struct is FIFO, false otherwise.
"""
isfifo(path)::Bool

"""
Return true if the file at path or file descriptor stat_struct is FIFO, false otherwise.
"""
isfifo(path_elements...)::Bool

"""
Return true if the file at path or file descriptor stat_struct is FIFO, false otherwise.
"""
isfifo(stat_struct)::Bool

"""
Return true if path points to a regular file, false otherwise.
"""
isfile(path)::Bool

"""
Return true if path points to a regular file, false otherwise.
"""
isfile(path_elements...)::Bool

"""
Return true if path points to a symbolic link, false otherwise.
"""
islink(path)::Bool

"""
Return true if path points to a symbolic link, false otherwise.
"""
islink(path_elements...)::Bool

"""
Return true if path is a mount point, false otherwise.
"""
ismount(path)::Bool

"""
Return true if path is a mount point, false otherwise.
"""
ismount(path_elements...)::Bool

"""
Return true if a valid filesystem entity exists at path, otherwise returns false.
"""
ispath(path)::Bool

"""
Return true if a valid filesystem entity exists at path, otherwise returns false.
"""
ispath(path_elements...)::Bool

"""
Return true if the file at path or file descriptor stat_struct have the setgid flag set, false otherwise.
"""
issetgid(path)::Bool

"""
Return true if the file at path or file descriptor stat_struct have the setgid flag set, false otherwise.
"""
issetgid(path_elements...)::Bool

"""
Return true if the file at path or file descriptor stat_struct have the setgid flag set, false otherwise.
"""
issetgid(stat_struct)::Bool

"""
Return true if the file at path or file descriptor stat_struct have the setuid flag set, false otherwise.
"""
issetuid(path)::Bool

"""
Return true if the file at path or file descriptor stat_struct have the setuid flag set, false otherwise.
"""
issetuid(path_elements...)::Bool

"""
Return true if the file at path or file descriptor stat_struct have the setuid flag set, false otherwise.
"""
issetuid(stat_struct)::Bool

"""
Return true if path points to a socket, false otherwise.
"""
issocket(path)::Bool

"""
Return true if path points to a socket, false otherwise.
"""
issocket(path_elements...)::Bool

"""
Return true if the file at path or file descriptor stat_struct have the sticky bit set, false otherwise.
"""
issticky(path)::Bool

"""
Return true if the file at path or file descriptor stat_struct have the sticky bit set, false otherwise.
"""
issticky(path_elements...)::Bool

"""
Return true if the file at path or file descriptor stat_struct have the sticky bit set, false otherwise.
"""
issticky(stat_struct)::Bool

"""
Return the current user's home directory.
"""
homedir()::String

"""
Get the directory part of a path. Trailing characters ('/' or '\') in the path are counted as part of the path.
"""
dirname(path::AbstractString)::String

"""
Get the file name part of a path.
"""
basename(path::AbstractString)::String

"""
Determine whether a path is absolute (begins at the root directory).
"""
isabspath(path::AbstractString)::Bool

"""
Determine whether a path refers to a directory (for example, ends with a path separator).
"""
isdirpath(path::AbstractString)::Bool

"""
Join path components into a full path. If some argument is an absolute path or (on Windows) has a drive specification that doesn't match the drive computed for the join of the preceding paths, then prior components are dropped.
"""
joinpath(parts::AbstractString...)::String

"""
Join path components into a full path. If some argument is an absolute path or (on Windows) has a drive specification that doesn't match the drive computed for the join of the preceding paths, then prior components are dropped.
"""
joinpath(parts::Vector{AbstractString})::String

"""
Join path components into a full path. If some argument is an absolute path or (on Windows) has a drive specification that doesn't match the drive computed for the join of the preceding paths, then prior components are dropped.
"""
joinpath(parts::Tuple{AbstractString})::String

"""
Convert a set of paths to an absolute path by joining them together and adding the current directory if necessary. Equivalent to abspath(joinpath(path, paths...)).
"""
abspath(path::AbstractString, paths::AbstractString...)::String

"""
Convert a set of paths to a normalized path by joining them together and removing "." and ".." entries. Equivalent to normpath(joinpath(path, paths...)).
"""
normpath(path::AbstractString, paths::AbstractString...)::String

"""
Canonicalize a path by expanding symbolic links and removing "." and ".." entries. On case-insensitive case-preserving filesystems (typically Mac and Windows), the filesystem's stored case for the path is returned.
"""
realpath(path::AbstractString)::String

"""
Return a relative filepath to path either from the current directory or from an optional start directory. This is a path computation: the filesystem is not accessed to confirm the existence or nature of path or startpath.
"""
relpath(path::AbstractString, startpath::AbstractString = ".")::String

"""
On Unix systems, replace a tilde character at the start of a path with the current user's home directory.
"""
expanduser(path::AbstractString)::AbstractString

"""
On Unix systems, if the path starts with homedir(), replace it with a tilde character.
"""
contractuser(path::AbstractString)::AbstractString

"""
Check if the paths path_a and path_b refer to the same existing file or directory.
"""
samefile(path_a, path_b)::Any

"""
Split a path into a tuple of the directory name and file name.
"""
splitdir(path::AbstractString)::(dir::AbstractString, file::AbstractString)

"""
On Windows, split a path into the drive letter part and the path part. On Unix systems, the first component is always the empty string.
"""
splitdrive(path::AbstractString)::(drive::AbstractString, path::AbstractString)

"""
If the last component of a path contains one or more dots, split the path into everything before the last dot and everything including and after the dot. Otherwise, return a tuple of the argument unmodified and the empty string. "splitext" is short for "split extension".
"""
splitext(path::AbstractString)::(path_without_extension::String, extension::String)

"""
Split a file path into all its path components. This is the opposite of joinpath. Returns an array of substrings, one for each directory or file in the path, including the root directory if present.
"""
splitpath(path::AbstractString)::Vector{String}
