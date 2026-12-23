const std = @import("std");

/// String formatting and parsing.
pub const fmt = struct {

  /// Use `std.fmt.default_max_depth` from `std.fmt`. Defined as `3`.
  pub const default_max_depth = 3;

  /// The `std.fmt.Alignment` enum in `std.fmt`.
  pub const Alignment = enum {

    /// Use `.left` when a `std.fmt.Alignment` value is expected.
    left,

    /// Use `.center` when a `std.fmt.Alignment` value is expected.
    center,

    /// Use `.right` when a `std.fmt.Alignment` value is expected.
    right,
  };

  /// Use `std.fmt.Case` from `std.fmt`. Defined as `enum { lower, upper }`.
  pub const Case = enum { lower, upper };

  /// The `std.fmt.Options` struct in `std.fmt`.
  pub const Options = struct {

    /// Field of `std.fmt.Options` with type `?usize`. Defaults to `null`.
    precision: ?usize,

    /// Field of `std.fmt.Options` with type `?usize`. Defaults to `null`.
    width: ?usize,

    /// Field of `std.fmt.Options` with type `Alignment`. Defaults to `default_alignment`.
    alignment: Alignment,

    /// Field of `std.fmt.Options` with type `u8`. Defaults to `default_fill_char`.
    fill: u8,

    /// Call `std.fmt.Options.toNumber(o: Options, mode: Number.Mode, case: Case)`. The result type is `Number`.
    pub fn toNumber(o: Options, mode: Number.Mode, case: Case) Number { unreachable; }
  };

  /// The `std.fmt.Number` struct in `std.fmt`.
  pub const Number = struct {

    /// Field of `std.fmt.Number` with type `Mode`. Defaults to `.decimal`.
    mode: Mode,

    /// Affects hex digits as well as floating point "inf"/"INF".
    case: Case,

    /// Field of `std.fmt.Number` with type `?usize`. Defaults to `null`.
    precision: ?usize,

    /// Field of `std.fmt.Number` with type `?usize`. Defaults to `null`.
    width: ?usize,

    /// Field of `std.fmt.Number` with type `Alignment`. Defaults to `default_alignment`.
    alignment: Alignment,

    /// Field of `std.fmt.Number` with type `u8`. Defaults to `default_fill_char`.
    fill: u8,

    /// The `std.fmt.Number.Mode` enum in `std.fmt.Number`.
    pub const Mode = enum {

      /// Use `.decimal` when a `std.fmt.Number.Mode` value is expected.
      decimal,

      /// Use `.binary` when a `std.fmt.Number.Mode` value is expected.
      binary,

      /// Use `.octal` when a `std.fmt.Number.Mode` value is expected.
      octal,

      /// Use `.hex` when a `std.fmt.Number.Mode` value is expected.
      hex,

      /// Use `.scientific` when a `std.fmt.Number.Mode` value is expected.
      scientific,

      /// Call `std.fmt.Number.Mode.base(mode: Mode)`. The result type is `?u8`.
      pub fn base(mode: Mode) ?u8 { unreachable; }
    };
  };

  /// The `std.fmt.Placeholder` struct in `std.fmt`.
  pub const Placeholder = struct {

    /// Field of `std.fmt.Placeholder` with type `[]const u8`.
    specifier_arg: []const u8,

    /// Field of `std.fmt.Placeholder` with type `u8`.
    fill: u8,

    /// Field of `std.fmt.Placeholder` with type `Alignment`.
    alignment: Alignment,

    /// Field of `std.fmt.Placeholder` with type `Specifier`.
    arg: Specifier,

    /// Field of `std.fmt.Placeholder` with type `Specifier`.
    width: Specifier,

    /// Field of `std.fmt.Placeholder` with type `Specifier`.
    precision: Specifier,

    /// Call `std.fmt.Placeholder.parse(comptime bytes: []const u8)`. The result type is `Placeholder`.
    pub fn parse(comptime bytes: []const u8) Placeholder { unreachable; }
  };

  /// The `std.fmt.Specifier` union in `std.fmt`.
  pub const Specifier = union {

    /// Use `.none` when a `std.fmt.Specifier` value is expected.
    none,

    /// Use `.number` when a `std.fmt.Specifier` value is expected.
    number,

    /// Use `.named` when a `std.fmt.Specifier` value is expected.
    named,
  };

  /// A stream based parser for format strings.
  ///
  /// Allows to implement formatters compatible with std.fmt without replicating
  /// the standard library behavior.
  pub const Parser = struct {

    /// Field of `std.fmt.Parser` with type `[]const u8`.
    bytes: []const u8,

    /// Field of `std.fmt.Parser` with type `usize`.
    i: usize,

    /// Call `std.fmt.Parser.number(self: *@This())`. The result type is `?usize`.
    pub fn number(self: *@This()) ?usize { unreachable; }

    /// Call `std.fmt.Parser.until(self: *@This(), delimiter: u8)`. The result type is `[]const u8`.
    pub fn until(self: *@This(), delimiter: u8) []const u8 { unreachable; }

    /// Call `std.fmt.Parser.char(self: *@This())`. The result type is `?u8`.
    pub fn char(self: *@This()) ?u8 { unreachable; }

    /// Call `std.fmt.Parser.maybe(self: *@This(), byte: u8)`. The result type is `bool`.
    pub fn maybe(self: *@This(), byte: u8) bool { unreachable; }

    /// Call `std.fmt.Parser.specifier(self: *@This())`. The result type is `!Specifier`.
    pub fn specifier(self: *@This()) !Specifier { unreachable; }

    /// Call `std.fmt.Parser.peek(self: *@This(), i: usize)`. The result type is `?u8`.
    pub fn peek(self: *@This(), i: usize) ?u8 { unreachable; }
  };

  /// Use `std.fmt.ArgSetType` from `std.fmt`. Defined as `u32`.
  pub const ArgSetType = u32;

  /// The `std.fmt.ArgState` struct in `std.fmt`.
  pub const ArgState = struct {

    /// Field of `std.fmt.ArgState` with type `usize`. Defaults to `0`.
    next_arg: usize,

    /// Field of `std.fmt.ArgState` with type `ArgSetType`. Defaults to `0`.
    used_args: ArgSetType,

    /// Field of `std.fmt.ArgState` with type `usize`.
    args_len: usize,

    /// Call `std.fmt.ArgState.hasUnusedArgs(self: *@This())`. The result type is `bool`.
    pub fn hasUnusedArgs(self: *@This()) bool { unreachable; }

    /// Call `std.fmt.ArgState.nextArg(self: *@This(), arg_index: ?usize)`. The result type is `?usize`.
    pub fn nextArg(self: *@This(), arg_index: ?usize) ?usize { unreachable; }
  };

  /// Asserts the rendered integer value fits in `buffer`.
  /// Returns the end index within `buffer`.
  pub fn printInt(buffer: []u8, value: anytype, base: u8, case: Case, options: Options) usize { unreachable; }

  /// Converts values in the range [0, 100) to a base 10 string.
  pub fn digits2(value: u8) [2]u8 { unreachable; }

  /// Creates a type suitable for instantiating and passing to a "{f}" placeholder.
  pub fn Alt(comptime Data: type, comptime formatFn: fn (data: Data, writer: *Writer) Writer.Error!void) type { unreachable; }

  /// Helper for calling alternate format methods besides one named "format".
  pub fn alt(context: anytype, comptime func_name: @EnumLiteral()) Alt(@TypeOf(context), @field(@TypeOf(context), @tagName(func_name))) { unreachable; }

  /// Use `std.fmt.ParseIntError` from `std.fmt`. See `fmt.zig` for the target-specific definition.
  pub const ParseIntError = undefined;

  /// Parses the string `buf` as signed or unsigned representation in the
  /// specified base of an integral value of type `T`.
  ///
  /// When `base` is zero the string prefix is examined to detect the true base:
  ///  * A prefix of "0b" implies base=2,
  ///  * A prefix of "0o" implies base=8,
  ///  * A prefix of "0x" implies base=16,
  ///  * Otherwise base=10 is assumed.
  ///
  /// Ignores '_' character in `buf`.
  /// See also `parseUnsigned`.
  pub fn parseInt(comptime T: type, buf: []const u8, base: u8) ParseIntError!T { unreachable; }

  /// Like `parseInt`, but with a generic `Character` type.
  pub fn parseIntWithGenericCharacter(comptime Result: type, comptime Character: type, buf: []const Character, base: u8) ParseIntError!Result { unreachable; }

  /// Parses the string `buf` as unsigned representation in the specified base
  /// of an integral value of type `T`.
  ///
  /// When `base` is zero the string prefix is examined to detect the true base:
  ///  * A prefix of "0b" implies base=2,
  ///  * A prefix of "0o" implies base=8,
  ///  * A prefix of "0x" implies base=16,
  ///  * Otherwise base=10 is assumed.
  ///
  /// Ignores '_' character in `buf`.
  /// See also `parseInt`.
  pub fn parseUnsigned(comptime T: type, buf: []const u8, base: u8) ParseIntError!T { unreachable; }

  /// Parses a number like '2G', '2Gi', or '2GiB'.
  pub fn parseIntSizeSuffix(buf: []const u8, digit_base: u8) ParseIntError!usize { unreachable; }

  /// Use `std.fmt.parseFloat` from `std.fmt`. Defined as `@import("fmt/parse_float.zig").parseFloat`.
  pub const parseFloat = @import("fmt/parse_float.zig").parseFloat;

  /// Use `std.fmt.ParseFloatError` from `std.fmt`. Defined as `@import("fmt/parse_float.zig").ParseFloatError`.
  pub const ParseFloatError = @import("fmt/parse_float.zig").ParseFloatError;

  /// Convert an ASCII digit using the given base. An invalid character or a value outside the base gives `error.InvalidCharacter`.
  pub fn charToDigit(c: u8, base: u8) (error{InvalidCharacter}!u8) { unreachable; }

  /// Convert a digit value to its ASCII character. Choose the case used for alphabetic digits.
  pub fn digitToChar(digit: u8, case: Case) u8 { unreachable; }

  /// Deprecated in favor of `mem.PrintError`.
  pub const BufPrintError = mem.PrintError;

  /// Deprecated in favor of `mem.print`.
  pub fn bufPrint(buf: []u8, comptime fmt: []const u8, args: anytype) BufPrintError![]u8 { unreachable; }

  /// Deprecated in favor of `mem.printSentinel`.
  pub fn bufPrintSentinel(buf: []u8, comptime fmt: []const u8, args: anytype, comptime sentinel: u8) BufPrintError![:sentinel]u8 { unreachable; }

  /// Count the characters needed for format.
  pub fn count(comptime fmt: []const u8, args: anytype) usize { unreachable; }

  /// Deprecated in favor of `Allocator.print`.
  pub fn allocPrint(gpa: Allocator, comptime fmt: []const u8, args: anytype) Allocator.Error![]u8 { unreachable; }

  /// Deprecated in favor of `Allocator.printSentinel`.
  pub fn allocPrintSentinel(gpa: Allocator, comptime fmt: []const u8, args: anytype, comptime sentinel: u8) Allocator.Error![:sentinel]u8 { unreachable; }

  /// Format constant arguments at compile time and return a sentinel-terminated string that needs no allocation at runtime.
  pub fn comptimePrint(comptime fmt: []const u8, args: anytype) *const [count(fmt, args):0]u8 { unreachable; }

  /// Encodes a sequence of bytes as hexadecimal digits.
  /// Returns an array containing the encoded bytes.
  pub fn bytesToHex(input: anytype, case: Case) [input.len * 2]u8 { unreachable; }

  /// Decodes the sequence of bytes represented by the specified string of
  /// hexadecimal characters.
  /// Returns a slice of the output buffer containing the decoded bytes.
  pub fn hexToBytes(out: []u8, input: []const u8) ![]u8 { unreachable; }

  /// Use `std.fmt.hex_charset` from `std.fmt`. Defined as `"0123456789abcdef"`.
  pub const hex_charset = "0123456789abcdef";

  /// Converts an unsigned integer of any multiple of u8 to an array of lowercase
  /// hex bytes, little endian.
  pub fn hex(x: anytype) [@typeInfo(@TypeOf(x)).int.bits / 4]u8 { unreachable; }
};
