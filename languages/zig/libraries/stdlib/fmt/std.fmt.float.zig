const std = @import("std");

/// This file implements the ryu floating point conversion algorithm:
/// https://dl.acm.org/doi/pdf/10.1145/3360595
pub const float = struct {

  /// Any buffer used for `format` must be at least this large. This is asserted. A runtime check will
  /// additionally be performed if more bytes are required.
  pub const min_buffer_size = 53;

  /// Returns the minimum buffer size needed to print every float of a specific type and format.
  pub fn bufferSize(comptime mode: Mode, comptime T: type) comptime_int { unreachable; }

  /// Use `std.fmt.float.Error` from `std.fmt.float`. See `float.zig` for the target-specific definition.
  pub const Error = undefined;

  /// The `std.fmt.float.Mode` enum in `std.fmt.float`.
  pub const Mode = enum {

    /// Use `.scientific` when a `std.fmt.float.Mode` value is expected.
    scientific,

    /// Use `.decimal` when a `std.fmt.float.Mode` value is expected.
    decimal,
  };

  /// The `std.fmt.float.Options` struct in `std.fmt.float`.
  pub const Options = struct {

    /// Field of `std.fmt.float.Options` with type `Mode`. Defaults to `.scientific`.
    mode: Mode,

    /// Field of `std.fmt.float.Options` with type `?usize`. Defaults to `null`.
    precision: ?usize,
  };

  /// Format a floating-point value and write it to buffer. Returns a slice to the buffer containing
  /// the string representation.
  ///
  /// Full precision is the default. Any full precision float can be reparsed with std.fmt.parseFloat
  /// unambiguously.
  ///
  /// Scientific mode is recommended generally as the output is more compact and any type can be
  /// written in full precision using a buffer of only `min_buffer_size`.
  ///
  /// When printing full precision decimals, use `bufferSize` to get the required space. It is
  /// recommended to bound decimal output with a fixed precision to reduce the required buffer size.
  pub fn render(buf: []u8, value: anytype, options: Options) Error![]const u8 { unreachable; }

  /// Call `std.fmt.float.FloatDecimal(comptime T: type)`. The result type is `type`.
  pub fn FloatDecimal(comptime T: type) type { unreachable; }

  /// Write a FloatDecimal to a buffer in scientific form.
  ///
  /// The buffer provided must be greater than `min_buffer_size` in length. If no precision is
  /// specified, this function will never return an error. If a precision is specified, up to
  /// `8 + precision` bytes will be written to the buffer. An error will be returned if the content
  /// will not fit.
  ///
  /// It is recommended to bound decimal formatting with an exact precision.
  pub fn formatScientific(comptime T: type, buf: []u8, f_: FloatDecimal(T), precision: ?usize) Error![]const u8 { unreachable; }

  /// Write a FloatDecimal to a buffer in decimal form.
  ///
  /// The buffer provided must be greater than `min_buffer_size` bytes in length. If no precision is
  /// specified, this may still return an error. If precision is specified, `2 + precision` bytes will
  /// always be written.
  pub fn formatDecimal(comptime T: type, buf: []u8, f_: FloatDecimal(T), precision: ?usize) Error![]const u8 { unreachable; }

  /// Convert a binary float representation to decimal.
  pub fn binaryToDecimal(comptime T: type, bits: T, mantissa_bits: std.math.Log2Int(T), exponent_bits: u5, explicit_leading_bit: bool, comptime tables: anytype) FloatDecimal(T) { unreachable; }

  /// The `std.fmt.float.Backend128_Tables` struct in `std.fmt.float`.
  pub const Backend128_Tables = struct {
  };

  /// The `std.fmt.float.Backend64_TablesFull` struct in `std.fmt.float`.
  pub const Backend64_TablesFull = struct {
  };

  /// The `std.fmt.float.Backend64_TablesSmall` struct in `std.fmt.float`.
  pub const Backend64_TablesSmall = struct {
  };
};
