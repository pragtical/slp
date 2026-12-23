use os;

// Import `os` to use these exported functions.
export namespace os {

  // Opens a file descriptor as an `fs::fs`. This file descriptor must be a
  // directory file. The file will be closed when the fs is closed.
  // Build selector `+dragonfly`.
  export fn dirfdopen(fd: io::file) *fs::fs;

  // Sets the buffer size to use with the getdents(2) system call, for use with
  // `fs::iter`. A larger buffer requires a larger runtime allocation, but can
  // scan large directories faster. The default buffer size is 32 KiB.
  //
  // This function is not portable.
  // Build selector `+dragonfly`.
  export fn dirfdfs_set_getdents_bufsz(fs: *fs::fs, sz: size) void;

  // Returns an `io::file` for this filesystem. This function is not portable.
  // Build selector `+dragonfly`.
  export fn dirfile(fs: *fs::fs) io::file;

  // Exit the program with the provided status code.
  // Build selector `+dragonfly`.
  export fn exit(status: int) never;

  // Returns the `fs::flag`s associated with a file descriptor. See fcntl(2),
  // ref F_GETFL.
  // Build selector `+dragonfly`.
  export fn getflags(file: io::file) (fs::flag | errors::error);

  // Sets the `fs::flag`s associated with a file descriptor. Changes to the
  // access mode (e.g. `fs::flag::RDWR` and file creation flags (e.g.
  // `fs::flag::CREATE`) are ignored. See fcntl(2), ref F_SETFL.
  // Build selector `+dragonfly`.
  export fn setflags(file: io::file, flags: fs::flag) (void | errors::error);

  // Returns the current working directory. The return value is statically
  // allocated and must be duplicated (see `strings::dup`) before calling getcwd
  // again.
  // Build selector `+dragonfly`.
  export fn getcwd() str;

  // Change the current working directory.
  // Build selector `+dragonfly`.
  export fn chdir(target: (*fs::fs | str)) (void | fs::error);

  // Changes the root directory of the process. Generally requires the caller to
  // have root or otherwise elevated permissions.
  //
  // This function is not appropriate for sandboxing.
  // Build selector `+dragonfly`.
  export fn chroot(target: str) (void | fs::error);

  // Returns true if the given mode of access is permissible. The use of this
  // function is discouraged as it can allow for a race condition to occur betwen
  // testing for the desired access mode and actually using the file should the
  // permissions of the file change between these operations. It is recommended
  // instead to attempt to use the file directly and to handle any errors that
  // should occur at that time.
  // Build selector `+dragonfly`.
  export fn access(path: str, mode: amode) (bool | fs::error);

  // Queries file system information mounted at the given path.
  //
  // The returned value is statically allocated and will be overwritten on
  // subsequent calls.
  // Build selector `+dragonfly`.
  export fn statvfs(path: str) (vfsstat | sys::errno);

  // Like `statvfs`, but accepts a file descriptor.
  //
  // The returned value is statically allocated and will be overwritten on
  // subsequent calls.
  // Build selector `+dragonfly`.
  export fn fstatvfs(fd: io::file) (vfsstat | sys::errno);

  // Returns a slice of the environment strings in the form KEY=VALUE.
  // Build selector `+dragonfly`.
  export fn getenvs() []str;

  // Returns the host kernel name.
  // Build selector `+dragonfly`.
  export fn sysname() const str;

  // Returns the host system hostname.
  // Build selector `+dragonfly`.
  export fn hostname() const str;

  // Returns the host kernel version.
  // Build selector `+dragonfly`.
  export fn release() const str;

  // Returns the host operating system version.
  // Build selector `+dragonfly`.
  export fn version() const str;

  // Returns the host operating system revision (e.g. 600516).
  // Same as used in sys/param.h.
  // Build selector `+dragonfly`.
  export fn revision() int;

  // Returns the host CPU architecture, in a platform-specific format. See
  // `architecture` for a more portable wrapper.
  // Build selector `+dragonfly`.
  export fn machine() const str;

  // Returns the host CPU architecture.
  // Build selector `+dragonfly`.
  export fn architecture() arch;

  // Returns the number of usable CPUs.
  //
  // On DragonFly, this is the number of logical CPUs not
  // the number of cores!
  // Build selector `+dragonfly`.
  export fn cpucount() (size | errors::error);

}
