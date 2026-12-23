const std = @import("std");

/// Access `std.zig.number_literal` after `const std = @import("std");`.
pub const number_literal = struct {

  /// Use `std.zig.number_literal.ParseError` from `std.zig.number_literal`. See `number_literal.zig` for the target-specific definition.
  pub const ParseError = undefined;

  /// Use `std.zig.number_literal.Base` from `std.zig.number_literal`. Defined as `enum(u8) { decimal = 10, hex = 16, binary = 2, octal = 8 }`.
  pub const Base = enum(u8) { decimal = 10, hex = 16, binary = 2, octal = 8 };

  /// Use `std.zig.number_literal.FloatBase` from `std.zig.number_literal`. Defined as `enum(u8) { decimal = 10, hex = 16 }`.
  pub const FloatBase = enum(u8) { decimal = 10, hex = 16 };

  /// The `std.zig.number_literal.Result` union in `std.zig.number_literal`.
  pub const Result = union {

    /// Result fits if it fits in u64
    int,

    /// Result is an int that doesn't fit in u64. Payload is the base, if it is
    /// not `.decimal` then the slice has a two character prefix.
    big_int,

    /// Result is a float. Payload is the base, if it is not `.decimal` then
    /// the slice has a two character prefix.
    float,

    /// Use `.failure` when a `std.zig.number_literal.Result` value is expected.
    failure,
  };

  /// The `std.zig.number_literal.Error` union in `std.zig.number_literal`.
  pub const Error = union {

    /// The number has leading zeroes.
    leading_zero,

    /// Expected a digit after base prefix.
    digit_after_base,

    /// The base prefix is in uppercase.
    upper_case_base,

    /// Float literal has an invalid base prefix.
    invalid_float_base,

    /// Repeated '_' digit separator.
    repeated_underscore,

    /// '_' digit separator after special character (+-.)
    invalid_underscore_after_special,

    /// Invalid digit for the specified base.
    invalid_digit,

    /// Invalid digit for an exponent.
    invalid_digit_exponent,

    /// Float literal has multiple periods.
    duplicate_period,

    /// Float literal has multiple exponents.
    duplicate_exponent,

    /// Exponent comes directly after '_' digit separator.
    exponent_after_underscore,

    /// Special character (+-.) comes directly after underscore.
    special_after_underscore,

    /// Number ends in special character (+-.)
    trailing_special,

    /// Number ends in '_' digit separator.
    trailing_underscore,

    /// Character not in [0-9a-zA-Z.+-_]
    invalid_character,

    /// [+-] not immediately after [pPeE]
    invalid_exponent_sign,

    /// Period comes after exponent.
    period_after_exponent,
  };

  /// Parse Zig number literal accepted by fmt.parseInt, fmt.parseFloat and big_int.setString.
  /// Valid for any number_literal token bytes.
  pub fn parseNumberLiteral(bytes: []const u8) Result { unreachable; }
};
