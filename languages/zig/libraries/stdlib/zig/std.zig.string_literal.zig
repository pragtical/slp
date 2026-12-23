const std = @import("std");

/// Access `std.zig.string_literal` after `const std = @import("std");`.
pub const string_literal = struct {

  /// Use `std.zig.string_literal.ParseError` from `std.zig.string_literal`. See `string_literal.zig` for the target-specific definition.
  pub const ParseError = undefined;

  /// The `std.zig.string_literal.ParsedCharLiteral` union in `std.zig.string_literal`.
  pub const ParsedCharLiteral = union {

    /// Use `.success` when a `std.zig.string_literal.ParsedCharLiteral` value is expected.
    success,

    /// Use `.failure` when a `std.zig.string_literal.ParsedCharLiteral` value is expected.
    failure,
  };

  /// The `std.zig.string_literal.Result` union in `std.zig.string_literal`.
  pub const Result = union {

    /// Use `.success` when a `std.zig.string_literal.Result` value is expected.
    success,

    /// Use `.failure` when a `std.zig.string_literal.Result` value is expected.
    failure,
  };

  /// The `std.zig.string_literal.Error` union in `std.zig.string_literal`.
  pub const Error = union {

    /// The character after backslash is missing or not recognized.
    invalid_escape_character,

    /// Expected hex digit at this index.
    expected_hex_digit,

    /// Unicode escape sequence had no digits with rbrace at this index.
    empty_unicode_escape_sequence,

    /// Expected hex digit or '}' at this index.
    expected_hex_digit_or_rbrace,

    /// Invalid unicode codepoint at this index.
    invalid_unicode_codepoint,

    /// Expected '{' at this index.
    expected_lbrace,

    /// Expected '}' at this index.
    expected_rbrace,

    /// Expected '\'' at this index.
    expected_single_quote,

    /// The character at this index cannot be represented without an escape sequence.
    invalid_character,

    /// `''`. Not returned for string literals.
    empty_char_literal,

    /// Call `std.zig.string_literal.Error.fmt(self: @This(), raw_string: []const u8)`. The result type is `std.fmt.Alt(FormatMessage, formatMessage)`.
    pub fn fmt(self: @This(), raw_string: []const u8) std.fmt.Alt(FormatMessage, formatMessage) { unreachable; }

    /// Call `std.zig.string_literal.Error.offset(err: Error)`. The result type is `usize`.
    pub fn offset(err: Error) usize { unreachable; }
  };

  /// Asserts the slice starts and ends with single-quotes.
  /// Returns an error if there is not exactly one UTF-8 codepoint in between.
  pub fn parseCharLiteral(slice: []const u8) ParsedCharLiteral { unreachable; }

  /// Parse an escape sequence from `slice[offset..]`. If parsing is successful,
  /// offset is updated to reflect the characters consumed.
  pub fn parseEscapeSequence(slice: []const u8, offset: *usize) ParsedCharLiteral { unreachable; }

  /// Parses `bytes` as a Zig string literal and writes the result to the `Writer` type.
  ///
  /// Asserts `bytes` has '"' at beginning and end.
  pub fn parseWrite(writer: *Writer, bytes: []const u8) Writer.Error!Result { unreachable; }

  /// Higher level API. Does not return extra info about parse errors.
  /// Caller owns returned memory.
  pub fn parseAlloc(allocator: std.mem.Allocator, bytes: []const u8) ParseError![]u8 { unreachable; }
};
