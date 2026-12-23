const std = @import("std");

/// Please see this accepted proposal for the long-term plans regarding
/// constant-time operations in Zig: https://github.com/ziglang/zig/issues/1776
pub const timing_safe = struct {

  /// Compares two arrays in constant time (for a given length) and returns whether they are equal.
  /// This function was designed to compare short cryptographic secrets (MACs, signatures).
  /// For all other applications, use mem.eql() instead.
  pub fn eql(comptime T: type, a: T, b: T) bool { unreachable; }

  /// Compare two integers serialized as arrays of the same size, in constant time.
  /// Returns .lt if a<b, .gt if a>b and .eq if a=b
  pub fn compare(comptime T: type, a: []const T, b: []const T, endian: Endian) Order { unreachable; }

  /// Add two integers serialized as arrays of the same size, in constant time.
  /// The result is stored into `result`, and `true` is returned if an overflow occurred.
  pub fn add(comptime T: type, a: []const T, b: []const T, result: []T, endian: Endian) bool { unreachable; }

  /// Subtract two integers serialized as arrays of the same size, in constant time.
  /// The result is stored into `result`, and `true` is returned if an underflow occurred.
  pub fn sub(comptime T: type, a: []const T, b: []const T, result: []T, endian: Endian) bool { unreachable; }

  /// Mark a value as sensitive or secret, helping to detect potential side-channel vulnerabilities.
  ///
  /// When Valgrind is enabled, this function allows for the detection of conditional jumps or lookups
  /// that depend on secrets or secret-derived data. Violations are reported by Valgrind as operations
  /// relying on uninitialized values.
  ///
  /// If Valgrind is disabled, it has no effect.
  ///
  /// Use this function to verify that cryptographic operations perform constant-time arithmetic on sensitive data,
  /// ensuring the confidentiality of secrets and preventing information leakage through side channels.
  pub fn classify(ptr: anytype) void { unreachable; }

  /// Mark a value as non-sensitive or public, indicating it's safe from side-channel attacks.
  ///
  /// Signals that a value has been securely processed and is no longer confidential, allowing for
  /// relaxed handling without fear of information leakage through conditional jumps or lookups.
  pub fn declassify(ptr: anytype) void { unreachable; }
};
