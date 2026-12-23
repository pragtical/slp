use os::exec;

// Import `os::exec` to use these exported functions.
export namespace exec {

  // Prepares a `command` based on its name and a list of arguments. The
  // argument list should not start with the command name; it will be added for
  // you. The argument list is borrowed from the strings you pass into this
  // command.
  //
  // If 'name' does not contain a '/', the $PATH will be consulted to find the
  // correct executable. If path resolution fails, `nocmd` is returned.
  //
  // let cmd = exec::cmd("echo", "hello world")!;
  // let proc = exec::start(&cmd)!;
  // let status = exec::wait(&proc)!;
  // assert(exec::check(&status) is void);
  //
  // By default, the new command will inherit the current process's environment.
  // To clear the environment, use `clearenv`.
  export fn cmd(name: str, args: str...) (command | error | nomem);

  // Frees state associated with a command. You only need to call this if you do
  // not execute the command with `exec` or `start`; in those cases the state
  // is cleaned up for you.
  export fn finish(cmd: *command) void;

  // Executes a prepared command in the current address space, overwriting the
  // running process with the new command.
  //
  // This function will only return if an error occurs.
  //
  // const cmd = exec::cmd("/bin/sh", "-c", "echo hello world")?;
  // const err = exec::exec(&cmd);
  // // This only runs if exec failed:
  // fmt::fatal("exec /bin/sh:", exec::strerror(err));
  export fn exec(cmd: *command) error;

  // Starts a prepared command in a new process.
  export fn start(cmd: *command) (process | error);

  // Empties the environment variables for the command. By default, the command
  // inherits the environment of the parent process.
  export fn clearenv(cmd: *command) void;

  // Adds or sets a variable in the command environment. This does not affect the
  // current process environment. `errors::invalid` is returned if the key
  // contains '=' or '\0', or if the value contains '\0'.
  export fn setenv(cmd: *command, key: str, value: str) (void | errors::invalid | nomem);

  // Removes a variable in the command environment. This does not affect the
  // current process environment. `errors::invalid` is returned if the key
  // contains '=' or '\0'.
  export fn unsetenv(cmd: *command, key: str) (void | errors::invalid);

  // Sets the 0th value of argv for this command. It is uncommon to need this.
  export fn setname(cmd: *command, name: str) (void | nomem);

  // Configures a file in the child process's file table, such that the file
  // described by the 'source' parameter is mapped onto file descriptor slot
  // 'child' in the child process via dup(2).
  //
  // This operation is performed atomically, such that the following code swaps
  // stdout and stderr:
  //
  // exec::addfile(&cmd, os::stderr_file, os::stdout_file);
  // exec::addfile(&cmd, os::stdout_file, os::stderr_file);
  //
  // Pass `nullfd` in the 'source' argument to map the child's file descriptor
  // to /dev/null or the appropriate platform-specific equivalent.
  //
  // Pass `closefd` in the 'source' argument to close a file descriptor which
  // was not opened with the CLOEXEC flag. Note that Hare opens all files with
  // CLOEXEC by default, so this is not usually necessary.
  //
  // To write to a process's stdin, capture its stdout, or pipe two programs
  // together, see the `pipe` function.
  export fn addfile(cmd: *command, child: io::file, source: (io::file | nullfd | closefd)) (void | nomem);

  // Closes all standard files (stdin, stdout, and stderr) in the child process.
  // Many programs do not work well under these conditions; you may want
  // `nullstd` instead.
  export fn closestd(cmd: *command) (void | nomem);

  // Redirects all standard files (stdin, stdout, and stderr) to /dev/null or the
  // platform-specific equivalent.
  export fn nullstd(cmd: *command) (void | nomem);

  // Configures the child process's working directory. This does not affect the
  // process environment. The path is borrowed from the input, and must outlive
  // the command.
  export fn chdir(cmd: *command, dir: str) void;

  // Looks up an executable by name in the path. Consults the $PATH environment
  // variable if no path argument is provided.
  //
  // The use of this function is lightly discouraged if `cmd` is suitable;
  // otherwise you may have a TOCTOU issue.
  //
  // The return value is statically allocated.
  export fn lookup(name: str, path: str = "") (str | fs::error);

  // Returns a human-readable message for the given error.
  export fn strerror(err: error) const str;

}
