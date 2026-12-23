use unix::tty;

// Import `unix::tty` to use these exported functions.
export namespace tty {

  // Returns whether the given stream is connected to a terminal.
  // Build selector `+dragonfly`.
  export fn isatty(fd: io::file) bool;

  // Returns a stream connected to the TTY of the current process. The caller must
  // close it using `io::close`.
  // Build selector `+dragonfly`.
  export fn open() (io::file | error);

  // Sets the process group on the foreground of this terminal.
  // Build selector `+dragonfly`.
  export fn tcsetpgrp(fd: io::file, pg: unix::pid) (void | errors::error);

  // Gets the process group on the foreground of this terminal.
  // Build selector `+dragonfly`.
  export fn tcgetpgrp(fd: io::file) (unix::pid | errors::error);

  // Opens an available pseudoterminal and returns the file descriptors of the
  // master and slave.
  // Build selector `+dragonfly`.
  export fn openpty() ((io::file, io::file) | fs::error);

  // Returns the filename of the pseudoterminal slave. The return value is
  // statically allocated and will be overwritten on subsequent calls to this
  // function.
  // Build selector `+dragonfly`.
  export fn ptsname(master: io::file) (str | error);

  // Sets the dimensions of the underlying pseudoterminal for an `io::file`.
  // Build selector `+dragonfly`.
  export fn set_winsize(pty: io::file, sz: ttysize) (void | error);

  // Retrieves serial port settings of the given terminal.
  // Build selector `+dragonfly`.
  export fn termios_query(file: io::file) (termios | errors::error);

  // Restores original serial port settings.
  // Build selector `+dragonfly`.
  export fn termios_restore(termios: *const termios) void;

  // Sets serial port settings.
  // Build selector `+dragonfly`.
  export fn termios_set(termios: *const termios) (void | errors::error);

  // Enables "raw" mode for this terminal, disabling echoing, line
  // editing, and signal handling. Users should call `termios_query`
  // prior to this to save the previous terminal settings, and
  // `termios_restore` to restore them before exiting.
  // Build selector `+dragonfly`.
  export fn makeraw(termios: *termios) (void | errors::error);

  // Disables "echo" on this terminal. Users should call `termios_restore` to
  // restore settings.
  // Build selector `+dragonfly`.
  export fn noecho(termios: *termios) (void | errors::error);

  // Enables "noncanonical" mode for this terminal, disabling line buffering and
  // line editing. Users should call `termios_restore` to restore settings.
  // Build selector `+dragonfly`.
  export fn noncanonical(termios: *termios) (void | errors::error);

  // Returns the dimensions of underlying terminal for an `io::file`.
  // Build selector `+dragonfly`.
  export fn winsize(fd: io::file) (ttysize | error);

}
