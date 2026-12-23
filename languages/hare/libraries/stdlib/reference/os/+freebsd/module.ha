use os;

// Import `os` to use these exported functions.
export namespace os {

  // Opens a file descriptor as an `fs::fs`. This file descriptor must be a
  // directory file. The file will be closed when the fs is closed.
  // Build selector `+freebsd`.
  export fn dirfdopen(fd: io::file) *fs::fs;

  // Sets the buffer size to use with the getdents(2) system call, for use with
  // `fs::iter`. A larger buffer requires a larger runtime allocation, but can
  // scan large directories faster. The default buffer size is 32 KiB.
  //
  // This function is not portable.
  // Build selector `+freebsd`.
  export fn dirfdfs_set_getdents_bufsz(fs: *fs::fs, sz: size) void;

  // Returns an `io::file` for this filesystem. This function is not portable.
  // Build selector `+freebsd`.
  export fn dirfile(fs: *fs::fs) io::file;

  // Exit the program with the provided status code.
  // Build selector `+freebsd`.
  export fn exit(status: int) never;

  // Returns the `fs::flag`s associated with a file descriptor. See fcntl(2),
  // ref F_GETFL.
  // Build selector `+freebsd`.
  export fn getflags(file: io::file) (fs::flag | errors::error);

  // Sets the `fs::flag`s associated with a file descriptor. Changes to the
  // access mode (e.g. `fs::flag::RDWR` and file creation flags (e.g.
  // `fs::flag::CREATE`) are ignored. See fcntl(2), ref F_SETFL.
  // Build selector `+freebsd`.
  export fn setflags(file: io::file, flags: fs::flag) (void | errors::error);

  // Returns the current working directory. The return value is statically
  // allocated and must be duplicated (see `strings::dup`) before calling getcwd
  // again.
  // Build selector `+freebsd`.
  export fn getcwd() str;

  // Change the current working directory.
  // Build selector `+freebsd`.
  export fn chdir(target: (*fs::fs | str)) (void | fs::error);

  // Changes the root directory of the process. Generally requires the caller to
  // have root or otherwise elevated permissions.
  //
  // This function is not appropriate for sandboxing.
  // Build selector `+freebsd`.
  export fn chroot(target: str) (void | fs::error);

  // Returns true if the given mode of access is permissible. The use of this
  // function is discouraged as it can allow for a race condition to occur betwen
  // testing for the desired access mode and actually using the file should the
  // permissions of the file change between these operations. It is recommended
  // instead to attempt to use the file directly and to handle any errors that
  // should occur at that time.
  // Build selector `+freebsd`.
  export fn access(path: str, mode: amode) (bool | fs::error);

  // Queries file system information mounted at the given path.
  //
  // The returned value is statically allocated and will be overwritten on
  // subsequent calls.
  // Build selector `+freebsd`.
  export fn statvfs(path: str) (vfsstat | sys::errno);

  // Like `statvfs`, but accepts a file descriptor.
  //
  // The returned value is statically allocated and will be overwritten on
  // subsequent calls.
  // Build selector `+freebsd`.
  export fn fstatvfs(fd: io::file) (vfsstat | sys::errno);

  // Creates a new anonymous `io::file` backed by memory.
  //
  // The initial file size is zero. It can be written to normally, or the size can
  // be set manually with `io::trunc`.
  //
  // This function is available on Linux and FreeBSD.
  // Build selector `+freebsd`.
  export fn memfd(name: str, flags: memfd_flag = memfd_flag::NONE) (io::file | errors::error);

  // Returns a slice of the environment strings in the form KEY=VALUE.
  // Build selector `+freebsd`.
  export fn getenvs() []str;

  // Returns the host kernel name.
  // Build selector `+freebsd`.
  export fn sysname() const str;

  // Returns the host system hostname.
  // Build selector `+freebsd`.
  export fn hostname() const str;

  // Returns the host kernel version.
  // Build selector `+freebsd`.
  export fn release() const str;

  // Returns the host operating system version.
  // Build selector `+freebsd`.
  export fn version() const str;

  // Returns the host CPU architecture, in a platform-specific format. See
  // `architecture` for a more portable wrapper.
  // Build selector `+freebsd`.
  export fn machine() const str;

  // Returns the host CPU architecture.
  // Build selector `+freebsd`.
  export fn architecture() arch;

  // Returns the number of usable CPUs.
  // Build selector `+freebsd`.
  export fn cpucount() (size | errors::error);

  // Opens (or creates, given `fs::flag::CREATE`) a global shared memory file
  // with the given name, suitable for use with `io::mmap` to establish shared
  // memory areas with other processes using the same name.
  //
  // The name must not contain any forward slashes (one is permissible at the
  // start, e.g. "/example") and cannot be "." or "..".
  //
  // The "oflag" parameter, if provided, must include either `fs::flag::RDONLY`
  // or `fs::flag::RDWR`, and may optionally add `fs::flag::CREATE`,
  // `fs::flag::EXCL`, and/or `fs::flag::TRUNC`, which are supported on all
  // POSIX-compatible platforms. Other platforms may support additional
  // non-standard flags; consult the shm_open(3) manual for your target system for
  // details.
  //
  // The new file descriptor always has CLOEXEC set regardless of the provided
  // flags. If creating a new shared memory object, set its initial size with
  // `io::trunc` before mapping it with `io::mmap`.
  //
  // Call `shm_unlink` to remove the global shared memory object.
  // Build selector `+freebsd`.
  export fn shm_open(name: str, oflag: fs::flag = fs::flag::CREATE | fs::flag::RDWR, mode: fs::mode = 0o600) (io::file | fs::error);

  // Removes the shared memory object with the given name. Processes which already
  // hold a reference to the file may continue to use the memory associated with
  // it. Once all processes have unmapped the associated shared memory object, or
  // exited, the memory is released.
  // Build selector `+freebsd`.
  export fn shm_unlink(name: str) (void | fs::error);

}
