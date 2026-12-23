const std = @import("std");

/// Access `std.valgrind.callgrind` after `const std = @import("std");`.
pub const callgrind = struct {

  /// The `std.valgrind.callgrind.ClientRequest` enum in `std.valgrind.callgrind`.
  pub const ClientRequest = enum {

    /// Use `.DumpStats` when a `std.valgrind.callgrind.ClientRequest` value is expected.
    DumpStats,

    /// Use `.ZeroStats` when a `std.valgrind.callgrind.ClientRequest` value is expected.
    ZeroStats,

    /// Use `.ToggleCollect` when a `std.valgrind.callgrind.ClientRequest` value is expected.
    ToggleCollect,

    /// Use `.DumpStatsAt` when a `std.valgrind.callgrind.ClientRequest` value is expected.
    DumpStatsAt,

    /// Use `.StartInstrumentation` when a `std.valgrind.callgrind.ClientRequest` value is expected.
    StartInstrumentation,

    /// Use `.StopInstrumentation` when a `std.valgrind.callgrind.ClientRequest` value is expected.
    StopInstrumentation,
  };

  /// Dump current state of cost centers, and zero them afterwards
  pub fn dumpStats() void { unreachable; }

  /// Dump current state of cost centers, and zero them afterwards.
  /// The argument is appended to a string stating the reason which triggered
  /// the dump. This string is written as a description field into the
  /// profile data dump.
  pub fn dumpStatsAt(pos_str: [*:0]const u8) void { unreachable; }

  /// Zero cost centers
  pub fn zeroStats() void { unreachable; }

  /// Toggles collection state.
  /// The collection state specifies whether the happening of events
  /// should be noted or if they are to be ignored. Events are noted
  /// by increment of counters in a cost center
  pub fn toggleCollect() void { unreachable; }

  /// Start full callgrind instrumentation if not already switched on.
  /// When cache simulation is done, it will flush the simulated cache;
  /// this will lead to an artificial cache warmup phase afterwards with
  /// cache misses which would not have happened in reality.
  pub fn startInstrumentation() void { unreachable; }

  /// Stop full callgrind instrumentation if not already switched off.
  /// This flushes Valgrinds translation cache, and does no additional
  /// instrumentation afterwards, which effectively will run at the same
  /// speed as the "none" tool (ie. at minimal slowdown).
  /// Use this to bypass Callgrind aggregation for uninteresting code parts.
  /// To start Callgrind in this mode to ignore the setup phase, use
  /// the option "--instr-atstart=no".
  pub fn stopInstrumentation() void { unreachable; }
};
