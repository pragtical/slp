use fs;

// Import `fs` to use these exported functions.
export namespace fs {

  // Closes a filesystem. The fs cannot be used after this function is called.
  export fn close(fs: *fs) void;

  // Opens a file.
  //
  // `flag::CREATE` isn't very useful with this function, since the new file's
  // mode is set to zero. For this use-case, use `create` instead.
  export fn open(fs: *fs, path: str, flags: flag = flag::RDONLY) (io::handle | error);

  // Opens a file, as an `io::file`. This file will be backed by an open file
  // handle on the host operating system, which may not be possible with all
  // filesystem implementations (such cases will return `io::unsupported`).
  //
  // `flag::CREATE` isn't very useful with this function, since the new file's
  // mode is set to zero. For this use-case, use `create_file` instead.
  export fn open_file(fs: *fs, path: str, flags: flag = flag::RDONLY) (io::file | error);

  // Creates a new file with the given mode if it doesn't already exist, and opens
  // it for writing.
  export fn create(fs: *fs, path: str, mode: mode, flags: flag = flag::WRONLY | flag::TRUNC) (io::handle | error);

  // Creates a new file with the given mode if it doesn't already exist, and opens
  // it as an `io::file` for writing. This file will be backed by an open file
  // handle on the host operating system, which may not be possible with all
  // filesystem implementations (such cases will return `io::unsupported`).
  export fn create_file(fs: *fs, path: str, mode: mode, flags: flag = flag::WRONLY | flag::TRUNC) (io::file | error);

  // Removes a file.
  export fn remove(fs: *fs, path: str) (void | error);

  // Renames a file. This generally only works if the source and destination path
  // are both on the same filesystem. See `move` for an implementation which
  // falls back on a "copy & remove" procedure in this situation.
  export fn rename(fs: *fs, oldpath: str, newpath: str) (void | error);

  // Moves a file. This will use `rename` if possible, and will fall back to
  // copy and remove if necessary.
  export fn move(fs: *fs, oldpath: str, newpath: str) (void | error);

  // Creates an `iterator` for a given directory to read its contents. The order
  // in which entries are returned is undefined. The user should call `next` to
  // enumerate entries, and `finish` when done iterating.
  export fn iter(fs: *fs, path: str) (*iterator | error);

  // Returns the next directory entry from an iterator, or done if none remain.
  // '.' and '..' are skipped. It is a programming error to call this again after
  // it has returned done. Calling this again after an error is safe. The list is
  // not guaranteed to be complete when an error has been returned.
  export fn next(iter: *iterator) (dirent | done | error);

  // Frees state associated with an `iterator`.
  export fn finish(iter: *iterator) void;

  // Obtains information about a file or directory. If the target is a symlink,
  // information is returned about the link, not its target.
  export fn stat(fs: *fs, path: str) (filestat | error);

  // Obtains information about an `io::file`.
  export fn fstat(fs: *fs, fd: io::file) (filestat | error);

  // Returns true if a node exists at the given path, or false if not.
  //
  // Note that testing for file existence before using the file can often lead to
  // race conditions. If possible, prefer to simply attempt to use the file (e.g.
  // via "open"), and handle the resulting error should the file not exist.
  export fn exists(fs: *fs, path: str) bool;

  // Returns the path referred to by a symbolic link. The return value is
  // statically allocated and will be overwritten on subsequent calls.
  export fn readlink(fs: *fs, path: str) (str | error);

  // Creates a directory.
  export fn mkdir(fs: *fs, path: str, mode: mode) (void | error);

  // Creates a directory if it doesn't exist, as well as all non-extant
  // directories in its path.
  export fn mkdirs(fs: *fs, path: str, mode: mode) (void | error);

  // Removes a directory. The target directory must be empty; see `rmdirall` to
  // remove its contents as well.
  export fn rmdir(fs: *fs, path: str) (void | error);

  // Changes mode flags on a file or directory.
  export fn chmod(fs: *fs, path: str, mode: mode) (void | error);

  // Changes mode flags on a `io::file`.
  export fn fchmod(fs: *fs, fd: io::file, mode: mode) (void | error);

  // Changes ownership of a file.
  export fn chown(fs: *fs, path: str, uid: uint, gid: uint) (void | error);

  // Changes ownership of a `io::file`.
  export fn fchown(fs: *fs, fd: io::file, uid: uint, gid: uint) (void | error);

  // Changes the access and modification time of a file. A void value will leave
  // the corresponding time unchanged.
  export fn chtimes(fs: *fs, path: str, atime: (time::instant | void), mtime: (time::instant | void)) (void | error);

  // Changes the access and modification time of an `io::file`. A void value
  // will leave the corresponding time unchanged.
  export fn fchtimes(fs: *fs, fd: io::file, atime: (time::instant | void), mtime: (time::instant | void)) (void | error);

  // Resolves a path to its absolute, normalized value. Relative paths will be
  // rooted (if supported by the fs implementation), and "." and ".." components
  // will be reduced. This function does not follow symlinks; see `realpath` if
  // you need this behavior. The return value is statically allocated; use
  // `strings::dup` to extend its lifetime.
  export fn resolve(fs: *fs, path: str) str;

  // Creates a new (hard) link at 'new' for the file at 'old'.
  export fn link(fs: *fs, old: str, new: str) (void | error);

  // Creates a new symbolic link at 'path' which points to 'target'.
  export fn symlink(fs: *fs, target: str, path: str) (void | error);

  // Returns a human-friendly representation of an error.
  export fn strerror(err: error) const str;

  // Returns the inode type of a `dirent` (i.e. file, directory, other). Does
  // not include mode bits.
  export fn dirent_type(iter: *iterator, ent: *dirent) (mode | error);

  // Duplicates a `dirent` object. Call `dirent_finish` to get rid of it
  // later.
  export fn dirent_dup(e: *dirent) (dirent | nomem);

  // Frees memory associated with a `dirent` object which was duplicated with
  // `dirent_dup`.
  export fn dirent_finish(e: *dirent) void;

  // Returns the path passed to `iter` when an `iterator` was created.
  export fn iter_path(iter: *iterator) const str;

  // Converts a mode into a Unix-like mode string (e.g. "-rw-r--r--"). The string
  // is statically allocated, use `strings::dup` to duplicate it or it will be
  // overwritten on subsequent calls.
  export fn mode_str(m: mode) const str;

  // Returns the permission bits of a file mode.
  export fn mode_perm(m: mode) mode;

  // Returns the type bits of a file mode.
  export fn mode_type(m: mode) mode;

  // Returns true if this item is a regular file.
  export fn isfile(mode: mode) bool;

  // Returns true if this item is a FIFO (named pipe).
  export fn isfifo(mode: mode) bool;

  // Returns true if this item is a directory.
  export fn isdir(mode: mode) bool;

  // Returns true if this item is a character device.
  export fn ischdev(mode: mode) bool;

  // Returns true if this item is a block device.
  export fn isblockdev(mode: mode) bool;

  // Returns true if this item is a symbolic link.
  export fn islink(mode: mode) bool;

  // Returns true if this item is a Unix socket.
  export fn issocket(mode: mode) bool;

  // Reads all entries from a directory. The caller must free the return value
  // with `dirents_free`.
  export fn readdir(fs: *fs, path: str) ([]dirent | error | nomem);

  // Frees a slice of `dirent`s.
  export fn dirents_free(dirents: []dirent) void;

  // Removes a directory, and anything in it.
  export fn rmdirall(fs: *fs, path: str) (void | error);

  // Canonicalizes a path in this filesystem by resolving all symlinks and
  // collapsing any "." or ".." path components. The return value is statically
  // allocated and will be overwritten on subsequent calls.
  export fn realpath(fs: *fs, path: str) (str | error);

}
