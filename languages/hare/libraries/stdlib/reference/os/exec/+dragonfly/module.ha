use os::exec;

// Import `os::exec` to use these exported functions.
export namespace exec {

  // Forks the current process, returning the `process` of the child (to the
  // parent) and void (to the child), or an error.
  // Build selector `+dragonfly`.
  export fn fork() (process | void | error);

  // Creates an anonymous pipe for use with `addfile`. Any data written to the
  // second file may be read from the first file. The caller should close one or
  // both of the file descriptors after they have transferred them to another
  // process, and after they have finished using them themselves, if applicable.
  //
  // This function will abort the process if the system is unable to allocate the
  // resources for a pipe. If you need to handle this error gracefully, you may
  // call `unix::pipe` yourself, but this may reduce the portability of your
  // software.
  //
  // To capture the standard output of a process:
  //
  // const (read, write) = exec::pipe();
  // exec::addfile(&cmd, os::stdout_file, write);
  // let proc = exec::start(&cmd)!;
  // io::close(write)!;
  //
  // let data = io::drain(read)!;
  // io::close(read)!;
  // exec::wait(&proc)!;
  //
  // To write to the standard input of a process:
  //
  // const (read, write) = exec::pipe();
  // exec::addfile(&cmd, os::stdin_file, read);
  // let proc = exec::start(&cmd)!;
  // io::close(read)!;
  //
  // io::writeall(write, data)!;
  // io::close(write)!;
  // exec::wait(&proc)!;
  // Build selector `+dragonfly`.
  export fn pipe() (io::file, io::file);

  // Same as `cmd` except that executable file is determined by `io::file`.
  // This function is not portable.
  // Build selector `+dragonfly`.
  export fn cmdfile(file: io::file, name: str, args: str...) (command | nomem);

  // Returns the currently running `process`.
  // Build selector `+dragonfly`.
  export fn self() process;

  // Waits for a process to complete, then returns its status information.
  // Build selector `+dragonfly`.
  export fn wait(proc: *process, flags: wait_flag = wait_flag::NONE) (status | error);

  // Waits for the first child process to complete, then returns its process info
  // and status
  // Build selector `+dragonfly`.
  export fn waitany(flags: wait_flag = wait_flag::NONE) ((process, status) | error);

  // Waits for all children to terminate succesfully. If a child process exits
  // with a nonzero status, returns its process info and exit status immediately,
  // not waiting for the remaining children.
  // Build selector `+dragonfly`.
  export fn waitall() (uint | error | !(process, exit_status));

  // Checks for process completion, returning its status information on
  // completion, or void if it is still running.
  // Build selector `+dragonfly`.
  export fn peek(proc: *process, flags: wait_flag = wait_flag::NONE) (status | void | error);

  // Checks if any child process has completed, returning its process info and
  // status if so.
  // Build selector `+dragonfly`.
  export fn peekany(flags: wait_flag = wait_flag::NONE) ((process, status) | void | error);

  // Returns a human friendly string describing the exit status. The string is
  // statically allocated; use `strings::dup` to extend its lifetime.
  // Build selector `+dragonfly`.
  export fn exitstr(status: exit_status) const str;

  // Returns the exit status of a completed process.
  // Build selector `+dragonfly`.
  export fn exit(stat: *status) exit_status;

  // Checks the exit status of a completed process, returning void if successful,
  // or its status code as an error type if not.
  // Build selector `+dragonfly`.
  export fn check(stat: *status) (void | !exit_status);

  // Terminates a process. On DragonFly, this sends `unix::signal::sig::TERM` to
  // the process.
  // Build selector `+dragonfly`.
  export fn kill(proc: process) (void | errors::error);

  // Sends a signal to a child process. This function is only supported on
  // Unix-like systems.
  // Build selector `+dragonfly`.
  export fn sig(proc: process, sig: signal::sig) (void | errors::error);

}
