const std = @import("std");

/// std.log is a standardized interface for logging which allows for the logging
/// of programs and libraries using this interface to be formatted and filtered
/// by the implementer of the `std.options.logFn` function.
///
/// Each log message has an associated scope enum, which can be used to give
/// context to the logging. The logging functions in std.log implicitly use a
/// scope of .default.
///
/// A logging namespace using a custom scope can be created using the
/// std.log.scoped function, passing the scope as an argument; the logging
/// functions in the resulting struct use the provided scope parameter.
/// For example, a library called 'libfoo' might use
/// `const log = std.log.scoped(.libfoo);` to use .libfoo as the scope of its
/// log messages.
///
/// For an example implementation of the `logFn` function, see `defaultLog`,
/// which is the default implementation. It outputs to stderr, using color if
/// supported. Its output looks like this:
/// ```
/// error: this is an error
/// error(scope): this is an error with a non-default scope
/// warning: this is a warning
/// info: this is an informative message
/// debug: this is a debugging message
/// ```
pub const log = struct {

  /// The `std.log.Level` enum in `std.log`.
  pub const Level = enum {

    /// Error: something has gone wrong. This might be recoverable or might
    /// be followed by the program exiting.
    err,

    /// Warning: it is uncertain if something has gone wrong or not, but the
    /// circumstances would be worth investigating.
    warn,

    /// Info: general messages about the state of the program.
    info,

    /// Debug: messages only useful for debugging.
    debug,

    /// Returns a string literal of the given level in full text form.
    pub fn asText(comptime self: Level) []const u8 { unreachable; }
  };

  /// The default log level is based on build mode.
  pub const default_level: Level = undefined;

  /// The `std.log.ScopeLevel` struct in `std.log`.
  pub const ScopeLevel = struct {

    /// Field of `std.log.ScopeLevel` with type `@EnumLiteral()`.
    scope: @EnumLiteral(),

    /// Field of `std.log.ScopeLevel` with type `Level`.
    level: Level,
  };

  /// Determine if a specific log message level and scope combination are enabled for logging.
  pub fn logEnabled(comptime level: Level, comptime scope: @EnumLiteral()) bool { unreachable; }

  /// Use `std.log.terminalMode` from `std.log`. Defined as `std.Options.logTerminalMode`.
  pub const terminalMode = std.Options.logTerminalMode;

  /// Call `std.log.defaultTerminalMode()`. The result type is `std.Io.Terminal.Mode`.
  pub fn defaultTerminalMode() std.Io.Terminal.Mode { unreachable; }

  /// The default implementation for the log function. Custom log functions may
  /// forward log messages to this function.
  ///
  /// Uses a 64-byte buffer for formatted printing which is flushed before this
  /// function returns.
  pub fn defaultLog(comptime level: Level, comptime scope: @EnumLiteral(), comptime format: []const u8, args: anytype) void { unreachable; }

  /// Call `std.log.defaultLogFileTerminal(comptime level: Level, comptime scope: @EnumLiteral(), comptime format: []const u8, args: anytype, t: std.Io.Terminal)`. The result type is `std.Io.Writer.Error!void`.
  pub fn defaultLogFileTerminal(comptime level: Level, comptime scope: @EnumLiteral(), comptime format: []const u8, args: anytype, t: std.Io.Terminal) std.Io.Writer.Error!void { unreachable; }

  /// Returns a scoped logging namespace that logs all messages using the scope
  /// provided here.
  pub fn scoped(comptime scope: @EnumLiteral()) type { unreachable; }

  /// Use `std.log.default_log_scope` from `std.log`. Defined as `.default`.
  pub const default_log_scope = .default;

  /// The default scoped logging namespace.
  pub const default = scoped(default_log_scope);

  /// Log an error message using the default scope. This log level is intended to
  /// be used when something has gone wrong. This might be recoverable or might
  /// be followed by the program exiting.
  pub const err = default.err;

  /// Log a warning message using the default scope. This log level is intended
  /// to be used if it is uncertain whether something has gone wrong or not, but
  /// the circumstances would be worth investigating.
  pub const warn = default.warn;

  /// Log an info message using the default scope. This log level is intended to
  /// be used for general messages about the state of the program.
  pub const info = default.info;

  /// Log a debug message using the default scope. This log level is intended to
  /// be used for messages which are only useful for debugging.
  pub const debug = default.debug;
};
