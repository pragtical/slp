const std = @import("std");

/// Access `std.static_string_map` after `const std = @import("std");`.
pub const static_string_map = struct {

  /// Static string map optimized for small sets of disparate string keys.
  /// Works by separating the keys by length at initialization and only checking
  /// strings of equal length at runtime.
  pub fn StaticStringMap(comptime V: type) type { unreachable; }

  /// Like `std.mem.eql`, but takes advantage of the fact that the lengths
  /// of `a` and `b` are known to be equal.
  pub fn defaultEql(a: []const u8, b: []const u8) bool { unreachable; }

  /// Like `std.ascii.eqlIgnoreCase` but takes advantage of the fact that
  /// the lengths of `a` and `b` are known to be equal.
  pub fn eqlAsciiIgnoreCase(a: []const u8, b: []const u8) bool { unreachable; }

  /// StaticStringMap, but accepts an equality function (`eql`).
  /// The `eql` function is only called to determine the equality
  /// of equal length strings. Any strings that are not equal length
  /// are never compared using the `eql` function.
  pub fn StaticStringMapWithEql(comptime V: type, comptime eql: fn (a: []const u8, b: []const u8) bool) type { unreachable; }
};
