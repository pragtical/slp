import "core:log"


// Implementation of logging facilities.
package log

  // When condition is `false` log a message at the `Fatal` level and abort the program.
  assert :: proc(condition: bool, message := #caller_expression(condition), loc := #caller_location)

  // When condition is `false` log a formatted message at the `Fatal` level and abort the program.
  assertf :: proc(condition: bool, fmt_str: string, args: ..any, loc := #caller_location)
  // Console logger proc for `log`. [Source](https://github.com/odin-lang/Odin/blob/master/core/log/console_logger_js.odin#L39)
  console_logger_proc :: proc(logger_data: rawptr, level: Level, text: string, options: Options, location := #caller_location)

  // Create a logger that outputs to the terminal.
  create_console_logger :: proc(lowest := Level.Debug, opt := Default_Console_Logger_Opts, ident := "", allocator := context.allocator) -> Logger

  // Create a logger that outputs to a file.
  create_file_logger :: proc(f: ^os.File, lowest := Level.Debug, opt := Default_File_Logger_Opts, ident := "", allocator := context.allocator) -> Logger

  // Create a logger that logs to all backing loggers.
  create_multi_logger :: proc(logs: ..Logger, allocator := context.allocator) -> Logger

  // Log a message at the `Debug` level.
  debug :: proc(args: ..any, sep := " ", location := #caller_location)

  // Log a formatted message at the `Debug` level.
  debugf :: proc(fmt_str: string, args: ..any, location := #caller_location)

  // Free the state allocated with `create_console_logger`.
  destroy_console_logger :: proc(log: Logger, allocator := context.allocator)

  // Free the state allocated with `create_file_logger` and close the file handle.
  destroy_file_logger :: proc(log: Logger, allocator := context.allocator)

  // Free the state allocated with `create_multi_logger`.
  destroy_multi_logger :: proc(log: Logger, allocator := context.allocator)

  // Helper used to build the part of the message including the log level.
  do_level_header :: proc(opts: Options, str: ^strings.Builder, level: Level)

  // Helper used to build the part of the message including the file location.
  do_location_header :: proc(opts: Options, buf: ^strings.Builder, location := #caller_location)

  // Helper used to build the part of the message including the data and time.
  do_time_header :: proc(opts: Options, buf: ^strings.Builder, t: time.Time)

  // When condition is `false` log a message at the `Fatal` level and abort the program.
  ensure :: proc(condition: bool, message := #caller_expression(condition), loc := #caller_location)

  // When condition is `false` log a formatted message at the `Fatal` level and abort the program.
  ensuref :: proc(condition: bool, fmt_str: string, args: ..any, loc := #caller_location)

  // Log a message at the `Error` level.
  error :: proc(args: ..any, sep := " ", location := #caller_location)

  // Log a formatted message at the `Error` level.
  errorf :: proc(fmt_str: string, args: ..any, location := #caller_location)

  // Log a message at the `Fatal` level.
  fatal :: proc(args: ..any, sep := " ", location := #caller_location)

  // Log a formatted message at the `Fatal` level.
  fatalf :: proc(fmt_str: string, args: ..any, location := #caller_location)
  // File logger proc for `log`. [Source](https://github.com/odin-lang/Odin/blob/master/core/log/file_console_logger.odin#L194)
  file_logger_proc :: proc(logger_data: rawptr, level: Level, text: string, options: Options, location := #caller_location)

  // Log a message at the `Info` level.
  info :: proc(args: ..any, sep := " ", location := #caller_location)

  // Log a formatted message at the `Info` level.
  infof :: proc(fmt_str: string, args: ..any, location := #caller_location)

  // Log a message at the desired level.
  log :: proc(level: Level, args: ..any, sep := " ", location := #caller_location)

  // Create an allocator that logs all allocations.
  log_allocator :: proc(la: ^Log_Allocator) -> runtime.Allocator

  // Log a formatted message at the desired level.
  logf :: proc(level: Level, fmt_str: string, args: ..any, location := #caller_location)

  // Create a logger that does nothing.
  nil_logger :: proc() -> Logger

  // Log a message at the `Fatal` level and abort the program.
  panic :: proc(args: ..any, location := #caller_location) -> !

  // Log a formatted message at the `Fatal` level and abort the program.
  panicf :: proc(fmt_str: string, args: ..any, location := #caller_location) -> !

  // Log a message at the `Warn` level.
  warn :: proc(args: ..any, sep := " ", location := #caller_location)

  // Log a formatted message at the `Warn` level.
  warnf :: proc(fmt_str: string, args: ..any, location := #caller_location)
