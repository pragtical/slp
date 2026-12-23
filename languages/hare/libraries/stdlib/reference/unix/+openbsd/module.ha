use unix;

// Import `unix` to use these exported functions.
export namespace unix {

  // Returns the current process user ID.
  // Build selector `+openbsd`.
  export fn getuid() uid;

  // Returns the current process effective user ID.
  // Build selector `+openbsd`.
  export fn geteuid() uid;

  // Returns the current process group ID.
  // Build selector `+openbsd`.
  export fn getgid() uid;

  // Returns the current process effective group ID.
  // Build selector `+openbsd`.
  export fn getegid() uid;

  // Sets the caller's user ID to the specified value. This generally requires
  // elevated permissions from the calling process.
  //
  // If the system returns an error, this function will abort the program. Failing
  // to handle errors from setuid is a grave security issue in your program, and
  // therefore we require this function to succeed. If you need to handle the
  // error case gracefully, call the appropriate syscall wrapper in `sys::` yourself,
  // and take extreme care to handle errors correctly.
  // Build selector `+openbsd`.
  export fn setuid(uid: uid) void;

  // Sets the caller's effective user ID to the specified value. This generally
  // requires elevated permissions from the calling process.
  //
  // If the system returns an error, this function will abort the program. Failing
  // to handle errors from seteuid is a grave security issue in your program, and
  // therefore we require this function to succeed. If you need to handle the
  // error case gracefully, call the appropriate syscall wrapper in `sys::` yourself,
  // and take extreme care to handle errors correctly.
  // Build selector `+openbsd`.
  export fn seteuid(uid: uid) void;

  // Sets the caller's group ID to the specified value. This generally requires
  // elevated permissions from the calling process.
  //
  // If the system returns an error, this function will abort the program. Failing
  // to handle errors from setuid is a grave security issue in your program, and
  // therefore we require this function to succeed. If you need to handle the
  // error case gracefully, call the appropriate syscall wrapper in `sys::` yourself,
  // and take extreme care to handle errors correctly.
  // Build selector `+openbsd`.
  export fn setgid(gid: gid) void;

  // Sets the caller's effective group ID to the specified value. This generally
  // requires elevated permissions from the calling process.
  //
  // If the system returns an error, this function will abort the program. Failing
  // to handle errors from setegid is a grave security issue in your program, and
  // therefore we require this function to succeed. If you need to handle the
  // error case gracefully, call the appropriate syscall wrapper in `sys::` yourself,
  // and take extreme care to handle errors correctly.
  // Build selector `+openbsd`.
  export fn setegid(gid: gid) void;

  // Returns a list of supplementary group IDs for the current process. The
  // returned slice is statically allocated.
  // Build selector `+openbsd`.
  export fn getgroups() []gid;

  // Sets the list of supplementary group IDs which apply to the current process.
  // This generally requires elevated permissions.
  //
  // If the system returns an error, this function will abort the program. Failing
  // to handle errors from setgroups is a grave security issue in your program,
  // and therefore we require this function to succeed. If you need to handle the
  // error case gracefully, call the appropriate syscall wrapper in `sys::`
  // yourself, and take extreme care to handle errors correctly.
  // Build selector `+openbsd`.
  export fn setgroups(gids: []gid) void;

  // Returns the current process ID.
  // Build selector `+openbsd`.
  export fn getpid() pid;

  // Returns the parent process ID.
  // Build selector `+openbsd`.
  export fn getppid() pid;

  // Returns the current process group ID.
  // Build selector `+openbsd`.
  export fn getpgrp() pid;

  // Returns the process group associated with the given pid.
  // Build selector `+openbsd`.
  export fn getpgid(pid: pid) (pid | errors::noentry);

  // Sets the process group ID of the specified process. This function is
  // error-prone; see the notes in the POSIX specification for its many caveats.
  // Build selector `+openbsd`.
  export fn setpgid(targ: pid, pgid: pid) (void | errors::error);

  // Returns the current process's session ID.
  // Build selector `+openbsd`.
  export fn getsid() pid;

  // Returns the session ID associated with the given process.
  // Build selector `+openbsd`.
  export fn getpsid(pid: pid) (pid | errors::noentry | errors::noaccess);

  // Creates a new session and sets the current process to the session leader.
  // A new process group is also created with its process group ID equal to the
  // pid of the current process, and the current process is made the process group
  // leader.
  //
  // Upon return, the new session will have no controlling terminal. To establish
  // one, the caller must open a terminal file with `fs::flag::CTTY`; this
  // opt-in approach differs from the Unix norm where O_NOCTTY is required to
  // opt-out of establishing a controlling terminal.
  //
  // The current process cannot be a process group leader; this is a programmer
  // error and will cause a runtime assertion failure.
  // Build selector `+openbsd`.
  export fn setsid() void;

  // Adds the argument to the niceness of the current process. The input should be
  // between -20 and 19 (inclusive); lower numbers represent a higher priority.
  // Generally, you must have elevated permissions to reduce your niceness, but
  // not to increase it.
  // Build selector `+openbsd`.
  export fn nice(inc: int) (void | errors::error);

  // Create a pair of two linked `io::file`s, such that any data written to the
  // second `io::file` may be read from the first.
  // Build selector `+openbsd`.
  export fn pipe(flags: pipe_flag = 0) ((io::file, io::file) | errors::error);

  // Returns the current limits for a `resource`.
  // Build selector `+openbsd`.
  export fn getrlimit(res: resource) rlimit;

  // Modifies a `resource` limit.
  // Build selector `+openbsd`.
  export fn setrlimit(res: resource, limit: *rlimit) (void | errors::error);

  // Sets the file mode creation mask for the current process and return the
  // previous value of the mask.
  // Build selector `+openbsd`.
  export fn umask(mode: fs::mode) fs::mode;

}
