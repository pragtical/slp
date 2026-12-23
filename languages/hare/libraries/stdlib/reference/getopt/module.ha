use getopt;

// Import `getopt` to use these exported functions.
export namespace getopt {

  // Converts a parsing error into a human-friendly string. The result may be
  // statically allocated.
  export fn strerror(err: error) str;

  // A wrapper for `tryparse` in which if an error occurs, details are printed
  // to `os::stderr` (as in `printusage`), and `os::exit` is called with
  // `os::status::FAILURE`.
  export fn parse(args: []str, help: help...) command;

  // Parses command line arguments and returns a `command`, or an `error`
  // if an error occurs. The argument list must include the command name as
  // the first item; `os::args` fulfills this criteria.
  export fn tryparse(args: []str, help: help...) (command | error | nomem);

  // Frees resources associated with the return value of `parse`.
  export fn finish(cmd: *command) void;

  // Prints command usage to the provided stream.
  export fn printusage(out: io::handle, name: str, help: []help) (void | io::error);

  // Prints command help to the provided stream.
  export fn printhelp(out: io::handle, name: str, help: []help) (void | io::error);

}
