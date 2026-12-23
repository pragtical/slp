use os;

// Import `os` to use these exported functions.
export namespace os {

  // Opens a file and allocates read and/or write buffers for buffered I/O. To
  // open an unbuffered `io::file` see `open`.
  //
  // `fs::flag::CREATE` isn't very useful with this function, since the new
  // file's mode is set to zero. For this use-case, use `create` instead.
  export fn open_buffered(path: str, flags: fs::flag = fs::flag::RDONLY) (bufio::stream | fs::error | nomem);

  // Creates a new file with the given mode if it doesn't already exist and opens
  // it for writing, allocating read and/or write buffers for buffered I/O. To
  // open an unbuffered `io::file` see `create`.
  //
  // Only the permission bits of the mode are used. If other bits are set, they
  // are discarded.
  export fn create_buffered(path: str, mode: fs::mode, flags: fs::flag = fs::flag::WRONLY | fs::flag::TRUNC) (bufio::stream | fs::error | nomem);

  // Returns a portable string for an `arch`.
  export fn arch_name(arch: arch) const str;

  // Looks up an environment variable and returns its value, or void if unset.
  export fn getenv(name: const str) (str | void);

  // Looks up an environment variable and returns its value, or a default value if
  // unset.
  export fn tryenv(name: const str, default: str) str;

  // Sets an environment variable, overwriting it if it's already set.
  // `errors::invalid` is returned if the key contains '=' or '\0', or if the
  // value contains '\0'.
  export fn setenv(name: const str, value: const str) (void | errors::invalid | nomem);

  // Unsets an environment variable. Does nothing if the variable isn't set.
  // `errors::invalid` is returned if the name contains '=' or '\0'.
  export fn unsetenv(name: const str) (void | errors::invalid);

  // Removes a file.
  export fn remove(path: str) (void | fs::error);

  // Renames a file. This generally only works if the source and destination path
  // are both on the same filesystem. See `move` for an implementation which
  // falls back on a "copy & remove" procedure in this situation.
  export fn rename(oldpath: str, newpath: str) (void | fs::error);

  // Moves a file. This will use `rename` if possible, and will fall back to
  // copy and remove if necessary.
  export fn move(oldpath: str, newpath: str) (void | fs::error);

  // Creates an `fs::iterator` for a given directory to read its contents. The
  // order in which entries are returned is undefined. The user should call
  // `fs::next` to enumerate entries, and `fs::finish` when done iterating.
  export fn iter(path: str) (*fs::iterator | fs::error);

  // Reads all entries from a directory. The caller must free the return value
  // with `fs::dirents_free`.
  export fn readdir(path: str) ([]fs::dirent | fs::error | nomem);

  // Returns file information for a given path. If the target is a symlink,
  // information is returned about the link, not its target.
  export fn stat(path: str) (fs::filestat | fs::error);

  // Returns file information for an `io::file`.
  export fn fstat(fd: io::file) (fs::filestat | fs::error);

  // Returns true if a node exists at the given path, or false if not.
  //
  // Note that testing for file existence before using the file can often lead to
  // race conditions. If possible, prefer to simply attempt to use the file (e.g.
  // via "open"), and handle the resulting error should the file not exist.
  export fn exists(path: str) bool;

  // Creates a directory.
  export fn mkdir(path: str, mode: fs::mode) (void | fs::error);

  // Creates a directory if it doesn't exist, as well as all non-extant
  // directories in its path.
  export fn mkdirs(path: str, mode: fs::mode) (void | fs::error);

  // Removes a directory. The target directory must be empty; see `rmdirall` to
  // remove its contents as well.
  export fn rmdir(path: str) (void | fs::error);

  // Removes a directory, and anything in it.
  export fn rmdirall(path: str) (void | fs::error);

  // Changes mode flags on a file or directory. Type bits are discared.
  export fn chmod(path: str, mode: fs::mode) (void | fs::error);

  // Changes mode flags on a `io::file`. Type bits are discared.
  export fn fchmod(fd: io::file, mode: fs::mode) (void | fs::error);

  // Changes ownership of a file.
  export fn chown(path: str, uid: uint, gid: uint) (void | fs::error);

  // Changes ownership of a [io::file]].
  export fn fchown(fd: io::file, uid: uint, gid: uint) (void | fs::error);

  // Changes the access and modification time of a file. A void value will leave
  // the corresponding time unchanged.
  export fn chtimes(path: str, atime: (time::instant | void), mtime: (time::instant | void)) (void | fs::error);

  // Changes the access and modification time of an `io::file`. A void value
  // will leave the corresponding time unchanged.
  export fn fchtimes(fd: io::file, atime: (time::instant | void), mtime: (time::instant | void)) (void | fs::error);

  // Resolves a path to its absolute, normalized value. Relative paths will be
  // rooted (if supported by the host filesystem), and "." and ".." components
  // will be reduced. This function does not follow symlinks; see `realpath` if
  // you need this behavior. The return value is statically allocated; use
  // `strings::dup` to extend its lifetime.
  export fn resolve(path: str) str;

  // Returns the path referred to by a symbolic link. The return value is
  // statically allocated and will be overwritten on subsequent calls.
  export fn readlink(path: str) (str | fs::error);

  // Creates a new (hard) link at 'new' for the file at 'old'.
  export fn link(old: str, new: str) (void | fs::error);

  // Creates a new symbolic link at 'path' which points to 'target'.
  export fn symlink(target: str, path: str) (void | fs::error);

  // Opens a file.
  //
  // `fs::flag::CREATE` isn't very useful with this function, since the new
  // file's mode is set to zero. For this use-case, use `create` instead.
  //
  // The return value is an unbuffered `io::file`. For buffered I/O, see
  // `open_buffered`.
  export fn open(path: str, flags: fs::flag = fs::flag::RDONLY) (io::file | fs::error);

  // Creates a new file with the given mode if it doesn't already exist and opens
  // it for writing.
  //
  // Only the permission bits of the mode are used. If other bits are set, they
  // are discarded.
  //
  // The return value is an unbuffered `io::file`. For buffered I/O, see
  // `create_buffered`. To create a file without opening it, see `mkfile`.
  export fn create(path: str, mode: fs::mode, flags: fs::flag = fs::flag::WRONLY | fs::flag::TRUNC) (io::file | fs::error);

  // Canonicalizes a path in this filesystem by resolving all symlinks and
  // collapsing any "." or ".." path components.
  //
  // This function is a thin shim over `fs::realpath`, and the return value is
  // statically allocated by `fs::realpath`. Thus, calls to this function or to
  // `fs::realpath` will overwrite the return value of either function.
  export fn realpath(path: str) (str | fs::error);

  // Opens a directory as a filesystem.
  export fn diropen(path: str) (*fs::fs | fs::error);

}
