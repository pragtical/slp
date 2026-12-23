const std = @import("std");

/// Access `std.valgrind.cachegrind` after `const std = @import("std");`.
pub const cachegrind = struct {

  /// The `std.valgrind.cachegrind.ClientRequest` enum in `std.valgrind.cachegrind`.
  pub const ClientRequest = enum {

    /// Use `.StartInstrumentation` when a `std.valgrind.cachegrind.ClientRequest` value is expected.
    StartInstrumentation,

    /// Use `.StopInstrumentation` when a `std.valgrind.cachegrind.ClientRequest` value is expected.
    StopInstrumentation,
  };

  /// Start Cachegrind instrumentation if not already enabled. Use this in
  /// combination with `std.valgrind.cachegrind.stopInstrumentation` and
  /// `--instr-at-start` to measure only part of a client program's execution.
  pub fn startInstrumentation() void { unreachable; }

  /// Stop Cachegrind instrumentation if not already disabled. Use this in
  /// combination with `std.valgrind.cachegrind.startInstrumentation` and
  /// `--instr-at-start` to measure only part of a client program's execution.
  pub fn stopInstrumentation() void { unreachable; }
};
