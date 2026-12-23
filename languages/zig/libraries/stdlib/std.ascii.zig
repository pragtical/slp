const std = @import("std");

/// The 7-bit [ASCII](https://en.wikipedia.org/wiki/ASCII) character encoding standard.
///
/// This is not to be confused with the 8-bit [extended ASCII](https://en.wikipedia.org/wiki/Extended_ASCII) character encoding.
///
/// Even though this module concerns itself with 7-bit ASCII,
/// functions use `u8` as the type instead of `u7` for convenience and compatibility.
/// Characters outside of the 7-bit range are gracefully handled (e.g. by returning `false`).
///
/// See also: https://en.wikipedia.org/wiki/ASCII#Character_set
pub const ascii = struct {

  /// Use `std.ascii.lowercase` from `std.ascii`. Defined as `"abcdefghijklmnopqrstuvwxyz"`.
  pub const lowercase = "abcdefghijklmnopqrstuvwxyz";

  /// Use `std.ascii.uppercase` from `std.ascii`. Defined as `"ABCDEFGHIJKLMNOPQRSTUVWXYZ"`.
  pub const uppercase = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";

  /// Use `std.ascii.letters` from `std.ascii`. Defined as `lowercase ++ uppercase`.
  pub const letters = lowercase ++ uppercase;

  /// The C0 control codes of the ASCII encoding.
  ///
  /// See also: https://en.wikipedia.org/wiki/C0_and_C1_control_codes and `isControl`
  pub const control_code = struct {

    /// Null.
    pub const nul = 0x00;

    /// Start of Heading.
    pub const soh = 0x01;

    /// Start of Text.
    pub const stx = 0x02;

    /// End of Text.
    pub const etx = 0x03;

    /// End of Transmission.
    pub const eot = 0x04;

    /// Enquiry.
    pub const enq = 0x05;

    /// Acknowledge.
    pub const ack = 0x06;

    /// Bell, Alert.
    pub const bel = 0x07;

    /// Backspace.
    pub const bs = 0x08;

    /// Horizontal Tab, Tab ('\t').
    pub const ht = 0x09;

    /// Line Feed, Newline ('\n').
    pub const lf = 0x0A;

    /// Vertical Tab.
    pub const vt = 0x0B;

    /// Form Feed.
    pub const ff = 0x0C;

    /// Carriage Return ('\r').
    pub const cr = 0x0D;

    /// Shift Out.
    pub const so = 0x0E;

    /// Shift In.
    pub const si = 0x0F;

    /// Data Link Escape.
    pub const dle = 0x10;

    /// Device Control One (XON).
    pub const dc1 = 0x11;

    /// Device Control Two.
    pub const dc2 = 0x12;

    /// Device Control Three (XOFF).
    pub const dc3 = 0x13;

    /// Device Control Four.
    pub const dc4 = 0x14;

    /// Negative Acknowledge.
    pub const nak = 0x15;

    /// Synchronous Idle.
    pub const syn = 0x16;

    /// End of Transmission Block
    pub const etb = 0x17;

    /// Cancel.
    pub const can = 0x18;

    /// End of Medium.
    pub const em = 0x19;

    /// Substitute.
    pub const sub = 0x1A;

    /// Escape.
    pub const esc = 0x1B;

    /// File Separator.
    pub const fs = 0x1C;

    /// Group Separator.
    pub const gs = 0x1D;

    /// Record Separator.
    pub const rs = 0x1E;

    /// Unit Separator.
    pub const us = 0x1F;

    /// Delete.
    pub const del = 0x7F;

    /// An alias to `dc1`.
    pub const xon = dc1;

    /// An alias to `dc3`.
    pub const xoff = dc3;
  };

  /// Returns whether the character is alphanumeric: A-Z, a-z, or 0-9.
  pub fn isAlphanumeric(c: u8) bool { unreachable; }

  /// Returns whether the character is alphabetic: A-Z or a-z.
  pub fn isAlphabetic(c: u8) bool { unreachable; }

  /// Returns whether the character is a control character.
  ///
  /// See also: `control_code`
  pub fn isControl(c: u8) bool { unreachable; }

  /// Returns whether the character is a digit.
  pub fn isDigit(c: u8) bool { unreachable; }

  /// Returns whether the character is a lowercase letter.
  pub fn isLower(c: u8) bool { unreachable; }

  /// Returns whether the character is printable and has some graphical representation,
  /// including the space character.
  pub fn isPrint(c: u8) bool { unreachable; }

  /// Returns whether the character has some graphical representation,
  pub fn isGraphical(c: u8) bool { unreachable; }

  /// Returns whether the character is a punctuation character.
  pub fn isPunctuation(c: u8) bool { unreachable; }

  /// Returns whether this character is included in `whitespace`.
  pub fn isWhitespace(c: u8) bool { unreachable; }

  /// Whitespace for general use.
  /// This may be used with e.g. `std.mem.trim` to trim whitespace.
  ///
  /// See also: `isWhitespace`
  pub const whitespace = [_]u8{ ' ', '\t', '\n', '\r', control_code.vt, control_code.ff };

  /// Returns whether the character is an uppercase letter.
  pub fn isUpper(c: u8) bool { unreachable; }

  /// Returns whether the character is a hexadecimal digit: A-F, a-f, or 0-9.
  pub fn isHex(c: u8) bool { unreachable; }

  /// Returns whether the character is a 7-bit ASCII character.
  pub fn isAscii(c: u8) bool { unreachable; }

  /// Uppercases the character and returns it as-is if already uppercase or not a letter.
  pub fn toUpper(c: u8) u8 { unreachable; }

  /// Lowercases the character and returns it as-is if already lowercase or not a letter.
  pub fn toLower(c: u8) u8 { unreachable; }

  /// Writes a lower case copy of `ascii_string` to `output`.
  /// Asserts `output.len >= ascii_string.len`.
  pub fn lowerString(output: []u8, ascii_string: []const u8) []u8 { unreachable; }

  /// Allocates a lower case copy of `ascii_string`.
  /// Caller owns returned string and must free with `allocator`.
  pub fn allocLowerString(allocator: std.mem.Allocator, ascii_string: []const u8) ![]u8 { unreachable; }

  /// Writes an upper case copy of `ascii_string` to `output`.
  /// Asserts `output.len >= ascii_string.len`.
  pub fn upperString(output: []u8, ascii_string: []const u8) []u8 { unreachable; }

  /// Allocates an upper case copy of `ascii_string`.
  /// Caller owns returned string and must free with `allocator`.
  pub fn allocUpperString(allocator: std.mem.Allocator, ascii_string: []const u8) ![]u8 { unreachable; }

  /// Compares strings `a` and `b` case-insensitively and returns whether they are equal.
  pub fn eqlIgnoreCase(a: []const u8, b: []const u8) bool { unreachable; }

  /// Compare the start of a byte slice against a prefix while ignoring ASCII letter case.
  pub fn startsWithIgnoreCase(haystack: []const u8, needle: []const u8) bool { unreachable; }

  /// Test the final bytes of a slice against a suffix using ASCII case folding.
  pub fn endsWithIgnoreCase(haystack: []const u8, needle: []const u8) bool { unreachable; }

  /// Finds `needle` in `haystack`, ignoring case, starting at index 0.
  pub fn findIgnoreCase(haystack: []const u8, needle: []const u8) ?usize { unreachable; }

  /// Finds `needle` in `haystack`, ignoring case, starting at `start_index`.
  /// Uses Boyer-Moore-Horspool algorithm on large inputs; `findIgnoreCasePosLinear` on small inputs.
  pub fn findIgnoreCasePos(haystack: []const u8, start_index: usize, needle: []const u8) ?usize { unreachable; }

  /// Consider using `findIgnoreCasePos` instead of this, which will automatically use a
  /// more sophisticated algorithm on larger inputs.
  pub fn findIgnoreCasePosLinear(haystack: []const u8, start_index: usize, needle: []const u8) ?usize { unreachable; }

  /// Returns the lexicographical order of two slices. O(n).
  pub fn orderIgnoreCase(lhs: []const u8, rhs: []const u8) std.math.Order { unreachable; }

  /// Returns the lexicographical order of two many-item pointers with NUL-termination. O(n).
  pub fn orderIgnoreCaseZ(lhs: [*:0]const u8, rhs: [*:0]const u8) std.math.Order { unreachable; }

  /// Returns the lexicographical order of two many-item pointers with NUL-termination until some specified bound. O(n).
  pub fn boundedOrderIgnoreCaseZ(lhs: [*:0]const u8, rhs: [*:0]const u8, bound: usize) std.math.Order { unreachable; }

  /// Returns whether the lexicographical order of `lhs` is lower than `rhs`.
  pub fn lessThanIgnoreCase(lhs: []const u8, rhs: []const u8) bool { unreachable; }

  /// The `std.ascii.HexEscape` struct in `std.ascii`.
  pub const HexEscape = struct {

    /// Field of `std.ascii.HexEscape` with type `[]const u8`.
    bytes: []const u8,

    /// Field of `std.ascii.HexEscape` with type `*const [16]u8`.
    charset: *const [16]u8,

    /// Use `std.ascii.HexEscape.upper_charset` from `std.ascii.HexEscape`. Defined as `"0123456789ABCDEF"`.
    pub const upper_charset = "0123456789ABCDEF";

    /// Use `std.ascii.HexEscape.lower_charset` from `std.ascii.HexEscape`. Defined as `"0123456789abcdef"`.
    pub const lower_charset = "0123456789abcdef";

    /// Call `std.ascii.HexEscape.format(se: HexEscape, w: *std.Io.Writer)`. The result type is `std.Io.Writer.Error!void`.
    pub fn format(se: HexEscape, w: *std.Io.Writer) std.Io.Writer.Error!void { unreachable; }
  };

  /// Replaces non-ASCII bytes with hex escapes.
  pub fn hexEscape(bytes: []const u8, case: std.fmt.Case) HexEscape { unreachable; }
};
