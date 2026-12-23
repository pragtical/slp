// `log` provides your application logging services. You can log to file or to the console and use different logging levels, so that you are not overwhelmed by the logs.
module log

  // Level defines the possible log levels, used by Log.set_level()
  pub enum Level

  // LogTarget defines the possible log targets, that Log supports
  pub enum LogTarget

  // TimeFormat define the log time string format, come from time/format.v
  pub enum TimeFormat

  // close closes the log file.
  pub fn (s Log) close()

  // debug logs line `s` via `send_output` if `Log.level` is greater than or equal to the `Level.debug` category.
  pub fn (s Log) debug(s string)

  // debug_with logs a debug record with structured fields, subject to the same
  // level filtering as `debug`.
  pub fn (s Log) debug_with(s string, fields map[string]string)

  // error logs line `s` via `send_output` if `Log.level` is greater than or equal to the `Level.error` category.
  pub fn (s Log) error(s string)

  // error_with logs an error record with structured fields, subject to the
  // same level filtering as `error`.
  pub fn (s Log) error_with(s string, fields map[string]string)

  // fatal logs line `s` via `send_output` if `Log.level` is greater than or equal to the `Level.fatal` category.
  // Note that this method performs a panic at the end, even if log level is not enabled.
  pub fn (s Log) fatal(s string)

  // fatal_with logs a fatal record with structured fields and panics, like
  // `fatal` does. Levels below the threshold are still fatal-panicking.
  pub fn (s Log) fatal_with(s string, fields map[string]string)

  // flush writes the log file content to disk.
  pub fn (s Log) flush()

  // free frees the given Log instance
  pub fn (s Log) free()

  // get_custom_time_format will get the log custom time format
  pub fn (s Log) get_custom_time_format() string

  // get_level gets the internal logging level.
  pub fn (s Log) get_level() Level

  // get_local_time will get the log using local time state
  pub fn (s Log) get_local_time() bool

  // get_short_tag will get the log short tag enable state
  pub fn (s Log) get_short_tag() bool

  // get_time_format will get the log time format
  pub fn (s Log) get_time_format() TimeFormat

  // info logs line `s` via `send_output` if `Log.level` is greater than or equal to the `Level.info` category.
  pub fn (s Log) info(s string)

  // info_with logs an info record with structured fields, subject to the same
  // level filtering as `info`. Output is a single-line JSON object with the
  // reserved keys time, level and msg plus the given fields, in sorted key
  // order. Fields using a reserved key are ignored; the plain-text methods (info, warn, ...) are unchanged.
  pub fn (s Log) info_with(s string, fields map[string]string)

  // log_to_console_too turns on logging to the console too, in addition to logging to a file.
  // You have to call it *after* calling .set_output_path(output_file_path).
  pub fn (s Log) log_to_console_too()

  // reopen reopens the log file. Useful for log rotation.
  // This does nothing if you are only writing to the console.
  pub fn (s Log) reopen() !

  // send_output writes log line `s` with `level` to either the log file or the console
  // according to the value of the `.output_target` field.
  pub fn (s Log) send_output(s &string, level Level)

  // set_always_flush called with true, will make the log flush after every single .fatal(), .error(), .warn(), .info(), .debug() call.
  // That can be much slower, if you plan to do lots of frequent calls, but if your program exits early or crashes, your logs will be more complete.
  pub fn (s Log) set_always_flush(should_flush_every_time bool)

  // set_custom_time_format will set the log custom time format
  // refer to time/custom_format() for more information
  // eg. 'MMMM Do YY N kk:mm:ss A' output like: January 1st 22 AD 13:45:33 PM
  pub fn (s Log) set_custom_time_format(f string)

  // set_full_logpath sets the output label and output path from `full_log_path`.
  pub fn (s Log) set_full_logpath(full_log_path string)

  // set_level sets the logging level to `level`. Messages for levels above it will skipped.
  // For example, after calling log.set_level(.info), log.debug('message') will produce nothing.
  // Call log.set_level(.disabled) to turn off the logging of all messages.
  pub fn (s Log) set_level(level Level)

  // set_local_time will set the log using local time
  pub fn (s Log) set_local_time(enabled bool)

  // set_output_label sets the `label` for the output.
  pub fn (s Log) set_output_label(label string)

  // set_output_path sets the file to which output is logged to.
  pub fn (s Log) set_output_path(output_file_path string)

  // set_output_stream sets the output stream to write log e.g. stderr, stdout, etc.
  pub fn (s Log) set_output_stream(stream io.Writer)

  // set_short_tag will set the log tag to it's short version
  // eg. '[FATAL]'=>'[F]', '[ERROR]'=>'[E]','[WARN ]'=>'[W]','[INFO ]'=>'[I]','[DEBUG]'=>'[D]'
  pub fn (s Log) set_short_tag(enabled bool)

  // set_time_format will set the log time format to a pre-defined format
  pub fn (s Log) set_time_format(f TimeFormat)

  // warn logs line `s` via `send_output` if `Log.level` is greater than or equal to the `Level.warn` category.
  pub fn (s Log) warn(s string)

  // warn_with logs a warning record with structured fields, subject to the
  // same level filtering as `warn`.
  pub fn (s Log) warn_with(s string, fields map[string]string)

  // debug logs a debug message
  pub fn (s ThreadSafeLog) debug(s string)

  // debug_with logs a structured debug record while holding the logger mutex.
  pub fn (s ThreadSafeLog) debug_with(s string, fields map[string]string)

  // error logs an error message
  pub fn (s ThreadSafeLog) error(s string)

  // error_with logs a structured error record while holding the logger mutex.
  pub fn (s ThreadSafeLog) error_with(s string, fields map[string]string)

  // fatal logs a fatal message, and panics
  pub fn (s ThreadSafeLog) fatal(s string)

  // fatal_with logs a structured fatal record while holding the logger mutex and panics.
  pub fn (s ThreadSafeLog) fatal_with(s string, fields map[string]string)

  // free frees the given ThreadSafeLog instance.
  pub fn (s ThreadSafeLog) free()

  // info logs an info messagep
  pub fn (s ThreadSafeLog) info(s string)

  // info_with logs a structured info record while holding the logger mutex.
  pub fn (s ThreadSafeLog) info_with(s string, fields map[string]string)

  // set_always_flush called with true, will make the log flush after every single .fatal(), .error(), .warn(), .info(), .debug() call.
  // That can be much slower, if you plan to do lots of frequent calls, but if your program exits early or crashes, your logs will be more complete.
  pub fn (s ThreadSafeLog) set_always_flush(should_flush bool)

  // set_level changes the log level
  pub fn (s ThreadSafeLog) set_level(level Level)

  // warn logs a warning message
  pub fn (s ThreadSafeLog) warn(s string)

  // warn_with logs a structured warn record while holding the logger mutex.
  pub fn (s ThreadSafeLog) warn_with(s string, fields map[string]string)

  // debug logs a `debug` message, using the default Logger instance
  pub fn debug(s string)

  // error logs an `error` message, using the default Logger instance
  pub fn error(s string)

  // fatal logs a `fatal` message, using the default Logger instance
  pub fn fatal(s string)

  // get_level returns the log level of the default Logger instance
  pub fn get_level() Level

  // get_logger returns a pointer to the current default logger instance
  pub fn get_logger() &Logger

  // info logs an `info` message, using the default Logger instance
  pub fn info(s string)

  // level_from_tag returns the log level from the given string.
  // It returns `none` when it does not find a match.
  pub fn level_from_tag(tag string) ?Level

  // new_thread_safe_log returns a new log structure, whose methods are safe
  // to call by multiple threads.
  pub fn new_thread_safe_log() &ThreadSafeLog

  // set_always_flush called with true, will make the log flush after every single .fatal(), .error(), .warn(), .info(), .debug() call.
  pub fn set_always_flush(should_flush_on_every_message bool)

  // set_level changes the log level of the default Logger instance
  pub fn set_level(level Level)

  // set_logger changes the default logger instance to the one provided by the user.
  // The existing logger will be freed, *after* the change is done.
  pub fn set_logger(logger &Logger)

  // target_from_label returns the log target from the given string.
  // It returns `none` when it does not find a match.
  pub fn target_from_label(label string) ?LogTarget

  // use_stdout will restore the old behaviour of logging to stdout, instead of stderr.
  // The replacement logger uses log_default_level (info by default).
  // It will also silence the deprecation note in the transition period.
  pub fn use_stdout()

  // error logs a `warning` message, using the default Logger instance
  pub fn warn(s string)

  // Logger is an interface that describes a generic Logger
  pub interface Logger
  // Namespace for the C declarations used to bridge the logging interface. Use `log.Logger` for application-defined logging backends.
  pub struct C {
  }

  // Log represents a logging object
  pub struct Log {
  pub:

    // log output to this file
    output_file_name string
  }

  // ThreadSafeLog embeds Log, and adds a mutex field.
  // It uses the mutex to synchronise accesses to the embedded Log.
  pub struct ThreadSafeLog {
  pub:
    // Mu referenced by `ThreadSafeLog`. Ensure the referenced value remains valid while this field is in use. Defaults to `sync.new_mutex()`. Used by `free()` and `set_level()`.
    mu &sync.Mutex
  }
