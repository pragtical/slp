use unix;

// Import `unix` to use these exported functions.
export namespace unix {

  // Returns the current process user ID.
  // Build selector `+dragonfly`.
  export fn getuid() uid;

  // Returns the current process effective user ID.
  // Build selector `+dragonfly`.
  export fn geteuid() uid;

  // Returns the current process group ID.
  // Build selector `+dragonfly`.
  export fn getgid() gid;

  // Returns the current process effective group ID.
  // Build selector `+dragonfly`.
  export fn getegid() gid;

  // Sets the caller's user ID to the specified value. This generally requires
  // elevated permissions from the calling process.
  //
  // If the system returns an error, this function will abort the program. Failing
  // to handle errors from setuid is a grave security issue in your program, and
  // therefore we require this function to succeed. If you need to handle the
  // error case gracefully, call the appropriate syscall wrapper in `sys::`
  // yourself, and take extreme care to handle errors correctly.
  // Build selector `+dragonfly`.
  export fn setuid(uid: uid) void;

  // Sets the caller's effective user ID to the specified value. This generally
  // requires elevated permissions from the calling process.
  //
  // If the system returns an error, this function will abort the program. Failing
  // to handle errors from seteuid is a grave security issue in your program, and
  // therefore we require this function to succeed. If you need to handle the
  // error case gracefully, call the appropriate syscall wrapper in `sys::`
  // yourself, and take extreme care to handle errors correctly.
  // Build selector `+dragonfly`.
  export fn seteuid(uid: uid) void;

  // Sets the caller's group ID to the specified value. This generally requires
  // elevated permissions from the calling process.
  //
  // If the system returns an error, this function will abort the program. Failing
  // to handle errors from setuid is a grave security issue in your program, and
  // therefore we require this function to succeed. If you need to handle the
  // error case gracefully, call the appropriate syscall wrapper in `sys::`
  // yourself, and take extreme care to handle errors correctly.
  // Build selector `+dragonfly`.
  export fn setgid(gid: gid) void;

  // Sets the caller's effective group ID to the specified value. This generally
  // requires elevated permissions from the calling process.
  //
  // If the system returns an error, this function will abort the program. Failing
  // to handle errors from setegid is a grave security issue in your program, and
  // therefore we require this function to succeed. If you need to handle the
  // error case gracefully, call the appropriate syscall wrapper in `sys::`
  // yourself, and take extreme care to handle errors correctly.
  // Build selector `+dragonfly`.
  export fn setegid(gid: gid) void;

  // Returns a list of supplementary group IDs for the current process. The
  // returned slice is statically allocated.
  // Build selector `+dragonfly`.
  export fn getgroups() []gid;

  // Sets the list of supplementary group IDs which apply to the current process.
  // This generally requires elevated permissions.
  //
  // If the system returns an error, this function will abort the program. Failing
  // to handle errors from setgroups is a grave security issue in your program,
  // and therefore we require this function to succeed. If you need to handle the
  // error case gracefully, call the appropriate syscall wrapper in `sys::`
  // yourself, and take extreme care to handle errors correctly.
  // Build selector `+dragonfly`.
  export fn setgroups(gids: []gid) void;

  // Returns the current process ID.
  // Build selector `+dragonfly`.
  export fn getpid() pid;

  // Returns the parent process ID.
  // Build selector `+dragonfly`.
  export fn getppid() pid;

  // Returns the current process group ID.
  // Build selector `+dragonfly`.
  export fn getpgrp() pid;

  // Returns the current process's session ID.
  // Build selector `+dragonfly`.
  export fn getsid() pid;

  // Returns the session ID associated with the given process.
  // Build selector `+dragonfly`.
  export fn getpsid(pid: pid) (pid | errors::noentry | errors::noaccess);

  // Adds the argument to the niceness of the current process. The input should be
  // between -20 and 19 (inclusive); lower numbers represent a higher priority.
  // Generally, you must have elevated permissions to reduce your niceness, but
  // not to increase it.
  // Build selector `+dragonfly`.
  export fn nice(inc: int) (void | errors::error);

  // Create a pair of two linked `io::file`s, such that any data written to the
  // second `io::file` may be read from the first.
  // Build selector `+dragonfly`.
  export fn pipe(flags: pipe_flag = 0) ((io::file, io::file) | errors::error);

  // Returns the current limits for a `resource`.
  // Build selector `+dragonfly`.
  export fn getrlimit(res: resource) rlimit;

  // Modifies a `resource` limit.
  // Build selector `+dragonfly`.
  export fn setrlimit(res: resource, limit: *rlimit) (void | errors::error);

  // Sets the file mode creation mask for the current process and return the
  // previous value of the mask.
  // Build selector `+dragonfly`.
  export fn umask(mode: fs::mode) fs::mode;

}
