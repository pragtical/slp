use log;

// Import `log` to use these exported functions.
export namespace log {

  // Prints data to the log, with a newline.
  export fn lprintln(log: *logger, fields: fmt::formattable...) void;

  // Formats and prints data to the log, with a newline.
  export fn lprintfln(log: *logger, fmt: str, fields: fmt::field...) void;

  // Prints data to the global log, with a newline.
  export fn println(fields: fmt::formattable...) void;

  // Formats and prints data to the global log, with a newline.
  export fn printfln(fmt: str, fields: fmt::field...) void;

  // Prints data to the log with a newline, then terminates the process.
  export fn lfatal(log: *logger, fields: fmt::formattable...) never;

  // Formats and prints data to the log with new line, then terminates the
  // process.
  export fn lfatalf(log: *logger, fmt: str, fields: fmt::field...) never;

  // Prints data to the global log with new line, then terminates the process.
  export fn fatal(fields: fmt::formattable...) never;

  // Formats and prints data to the global log with new line, then terminates the
  // process.
  export fn fatalf(fmt: str, fields: fmt::field...) never;

  // Sets the global logger instance to the provided logger.
  export fn setlogger(log: *logger) void;

  // Creates a new standard logger.
  export fn new(sink: io::handle) stdlogger;

}
